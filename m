From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Fri, 31 Dec 2021 00:56:01 +0000
Message-ID: <147801.c1003227886@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1003227886
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And another one:

* [ ] Fix ceph health functionality not working due to problem with `sudo: exit status: 1`:
    ```
    # ceph device scrape-health-metrics
    # ceph device get-health-metrics TOSHIBA_MG08ACA16TEY_71B0A033FVNG
    {
        "20211231-005226": {
            "dev": "/dev/sdg",
            "error": "smartctl failed",
            "nvme_smart_health_information_add_log_error": "nvme returned an error: sudo: exit status: 1",
            "nvme_smart_health_information_add_log_error_code": -22,
            "nvme_vendor": "toshiba_mg08aca16tey",
            "smartctl_error_code": -22,
            "smartctl_output": "smartctl returned an error (1): stderr:\nsudo: exit status: 1\nstdout:\n"
        }
    }
    ```
---

**Edit: I found the solution.**

In my own ceph service declaration, I'm using:
```nix
let
    # Utilities called by Ceph device health scraping, see:
    # https://docs.ceph.com/en/latest/rados/operations/devices/#enabling-monitoring
    # As per https://github.com/ceph/ceph-container/pull/1490/commits/c49e821599965ae92a88b2c78077ee03c4405895,
    # both the OSDs and the `mon` need this.
    # Ceph calls these utilities with `sudo`. That requires sudoers entries.
    # Sudoers entries require absolute path; that exact (nix store) path needs to
    # be used by Ceph, so it needs to be given to the systemd unit via `path`.
    # This is why we pair each `sudoersExtraRule` with the `package` to put onto
    # that `path`.
    #
    # Entries are based on:
    # https://github.com/ceph/ceph/blob/a2f5a3c1dbfa4dce41e25da4f029a8fdb8c8d864/sudoers.d/ceph-smartctl
    cephMonitoringSudoersCommandsAndPackages = [
      {
        package = pkgs.smartmontools;
        sudoersExtraRule = { # entry for `security.sudo.extraRules`
          users = [ config.users.users.ceph.name ];
          commands = [{
            command = "${lib.getBin pkgs.smartmontools}/bin/smartctl -x --json=o /dev/*";
            options = [ "NOPASSWD" ];
          }];
        };
      }
      {
        package = pkgs.nvme-cli;
        sudoersExtraRule = { # entry for `security.sudo.extraRules`
          users = [ config.users.users.ceph.name ];
          commands = [{
            command = "${lib.getBin pkgs.nvme-cli}/bin/nvme * smart-log-add --json /dev/*";
            options = [ "NOPASSWD" ];
          }];
        };
      }
    ];

    cephDeviceHealthMonitoringPathsOrPackages = with pkgs; [
      # Contains `sudo`. Ceph wraps this around the other health check programs.
      # Cannot use `pkgs.sudo` because that one is not SUID, see:
      # https://discourse.nixos.org/t/sudo-uid-issues/9133
      "/run/wrappers" # `systemd.services.<name>.path` adds the `bin/` subdir of this
    ] ++ map ({ package, ... }: package) cephMonitoringSudoersCommandsAndPackages;

in {
# ...

    # Allow ceph daemons (which run as user ceph) to collect device health metrics.
    security.sudo.extraRules =
      map ({ sudoersExtraRule, ... }: sudoersExtraRule) cephMonitoringSudoersCommandsAndPackages;

# ... in the declaration of the Ceph OSD services.systemd... unit:

      path = cephDeviceHealthMonitoringPathsOrPackages;

# ... in the declaration of the Ceph MON services.systemd... unit:

      path = cephDeviceHealthMonitoringPathsOrPackages;

}
```
