From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] auto-cpufreq: init at 1.5.1
Date: Tue, 15 Dec 2020 23:09:05 +0000
Message-ID: <106985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106985
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to use auto-cpufreq and so do others AdnanHodzic/auto-cpufreq#130

###### Things done
Create the auto-cpufreq package and add myself to maintainers

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

There really needs to be a NixOS module, but I will work on it after this gets merged.
Here is a temporary solution to get the systemd service:
```nix
environment.systemPackages = [ pkgs.auto-cpufreq ];

systemd.services.auto-cpufreq = {
    description = "auto-cpufreq - Automatic CPU speed & power optimizer for Linux";
    after = [ "network.target" "network-online.target" ];
    unitConfig.ConditionPathExists = "/var/log/auto-cpufreq.log";
    path = with pkgs; [ ncurses bash ];
    serviceConfig = {
      Type = "simple";
      User = "root";
      ExecStart = "${pkgs.auto-cpufreq}/bin/auto-cpufreq --daemon";
      StandardOutput = "append:/var/log/auto-cpufreq.log";
    };
    wantedBy = [ "multi-user.target" ];
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106985
base-commit: 037e9791a13ac64366cc324055bb380ca26c3b8a
