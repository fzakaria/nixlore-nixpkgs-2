From: "ramiuslr" <ramiuslr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cni: Cannot use it as nomad plugin
Date: Fri, 04 Aug 2023 21:02:26 +0000
Message-ID: <247218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247218
X-GitHub-Login: ramiuslr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to use the cni plugin with my nomad installation.
When I add it to my config, and then rebuild, the nomad service crashes, and the logs says that cni plugin is not working properly (see logs attached below).

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `pkgs.cni` to `services.nomad.extraSettingsPlugins`
2. run `nixos-rebuild switch`
3. confirm that `nomad.service` crashed: `journalctl -u nomad`

### Expected behavior
After the plugin is added to the configuration, and the system config is rebuilt, the nomad service should work properly, with cni plugin available.

### Screenshots
No screenshots, but logs and config here:

`journalctl -fu nomad`:
```console
août 04 22:38:09 nomad systemd[1]: Started Nomad.
août 04 22:38:09 nomad nomad[12520]: ==> WARNING: Bootstrap mode enabled! Potentially unsafe operation.
août 04 22:38:09 nomad nomad[12520]: ==> Loaded configuration from /etc/nomad.json
août 04 22:38:09 nomad nomad[12520]: ==> Starting Nomad agent...
août 04 22:38:09 nomad nomad[12520]: ==> Error starting agent: failed to create plugin loader: failed to initialize plugin loader: failed to fingerprint plugins: 1 error occurred:
août 04 22:38:09 nomad nomad[12520]:         * Unrecognized remote plugin message:
août 04 22:38:09 nomad nomad[12520]: This usually means
août 04 22:38:09 nomad nomad[12520]:   the plugin was not compiled for this architecture,
août 04 22:38:09 nomad nomad[12520]:   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:09 nomad nomad[12520]:   the plugin is not executable by this process due to file permissions, or
août 04 22:38:09 nomad nomad[12520]:   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:09 nomad nomad[12520]: Additional notes about plugin:
août 04 22:38:09 nomad nomad[12520]:   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:09 nomad nomad[12520]:   Mode: -r-xr-xr-x
août 04 22:38:09 nomad nomad[12520]:   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:09 nomad nomad[12520]:   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:09 nomad nomad[12520]:   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.669+0200 [ERROR] agent.plugin_loader.docker: failed to list pause containers: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin error=<nil>
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.672+0200 [ERROR] agent.plugin_loader: plugin process exited: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin path=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool pid=12529 error="exit status 1"
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.674+0200 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.674+0200 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin plugin=cnitool
août 04 22:38:09 nomad nomad[12520]:   error=
août 04 22:38:09 nomad nomad[12520]:   | Unrecognized remote plugin message:
août 04 22:38:09 nomad nomad[12520]:   | This usually means
août 04 22:38:09 nomad nomad[12520]:   |   the plugin was not compiled for this architecture,
août 04 22:38:09 nomad nomad[12520]:   |   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:09 nomad nomad[12520]:   |   the plugin is not executable by this process due to file permissions, or
août 04 22:38:09 nomad nomad[12520]:   |   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:09 nomad nomad[12520]:   |
août 04 22:38:09 nomad nomad[12520]:   | Additional notes about plugin:
août 04 22:38:09 nomad nomad[12520]:   |   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:09 nomad nomad[12520]:   |   Mode: -r-xr-xr-x
août 04 22:38:09 nomad nomad[12520]:   |   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:09 nomad nomad[12520]:   |   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:09 nomad nomad[12520]:   |   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:09 nomad nomad[12520]:
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.700+0200 [INFO]  agent.plugin_loader: plugin process exited: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin path=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/nomad-driver-podman pid=12535
août 04 22:38:09 nomad nomad[12520]:     2023-08-04T22:38:09.700+0200 [ERROR] agent: error starting agent:
août 04 22:38:09 nomad nomad[12520]:   error=
août 04 22:38:09 nomad nomad[12520]:   | failed to create plugin loader: failed to initialize plugin loader: failed to fingerprint plugins: 1 error occurred:
août 04 22:38:09 nomad nomad[12520]:   | \t* Unrecognized remote plugin message:
août 04 22:38:09 nomad nomad[12520]:   | This usually means
août 04 22:38:09 nomad nomad[12520]:   |   the plugin was not compiled for this architecture,
août 04 22:38:09 nomad nomad[12520]:   |   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:09 nomad nomad[12520]:   |   the plugin is not executable by this process due to file permissions, or
août 04 22:38:09 nomad nomad[12520]:   |   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:09 nomad nomad[12520]:   |
août 04 22:38:09 nomad nomad[12520]:   | Additional notes about plugin:
août 04 22:38:09 nomad nomad[12520]:   |   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:09 nomad nomad[12520]:   |   Mode: -r-xr-xr-x
août 04 22:38:09 nomad nomad[12520]:   |   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:09 nomad nomad[12520]:   |   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:09 nomad nomad[12520]:   |   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:09 nomad nomad[12520]:   |
août 04 22:38:09 nomad nomad[12520]:   |
août 04 22:38:09 nomad nomad[12520]:
août 04 22:38:09 nomad systemd[1]: nomad.service: Main process exited, code=exited, status=1/FAILURE
août 04 22:38:09 nomad systemd[1]: nomad.service: Failed with result 'exit-code'.
août 04 22:38:09 nomad systemd[1]: nomad.service: Unit process 9627 (nomad) remains running after unit stopped.
août 04 22:38:09 nomad systemd[1]: nomad.service: Consumed 95ms CPU time, no IO, received 8.8K IP traffic, sent 1018B IP traffic.
août 04 22:38:11 nomad systemd[1]: nomad.service: Scheduled restart job, restart counter is at 2.
août 04 22:38:11 nomad systemd[1]: Stopped Nomad.
août 04 22:38:11 nomad systemd[1]: nomad.service: Consumed 98ms CPU time, no IO, received 8.8K IP traffic, sent 1018B IP traffic.
août 04 22:38:11 nomad systemd[1]: nomad.service: Found left-over process 9627 (nomad) in control group while starting unit. Ignoring.
août 04 22:38:11 nomad systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
août 04 22:38:11 nomad systemd[1]: Started Nomad.
août 04 22:38:11 nomad nomad[12545]: ==> WARNING: Bootstrap mode enabled! Potentially unsafe operation.
août 04 22:38:11 nomad nomad[12545]: ==> Loaded configuration from /etc/nomad.json
août 04 22:38:11 nomad nomad[12545]: ==> Starting Nomad agent...
août 04 22:38:11 nomad nomad[12545]: ==> Error starting agent: failed to create plugin loader: failed to initialize plugin loader: failed to fingerprint plugins: 1 error occurred:
août 04 22:38:11 nomad nomad[12545]:         * Unrecognized remote plugin message:
août 04 22:38:11 nomad nomad[12545]: This usually means
août 04 22:38:11 nomad nomad[12545]:   the plugin was not compiled for this architecture,
août 04 22:38:11 nomad nomad[12545]:   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:11 nomad nomad[12545]:   the plugin is not executable by this process due to file permissions, or
août 04 22:38:11 nomad nomad[12545]:   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:11 nomad nomad[12545]: Additional notes about plugin:
août 04 22:38:11 nomad nomad[12545]:   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:11 nomad nomad[12545]:   Mode: -r-xr-xr-x
août 04 22:38:11 nomad nomad[12545]:   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:11 nomad nomad[12545]:   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:11 nomad nomad[12545]:   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.925+0200 [ERROR] agent.plugin_loader.docker: failed to list pause containers: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin error=<nil>
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.929+0200 [ERROR] agent.plugin_loader: plugin process exited: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin path=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool pid=12554 error="exit status 1"
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.931+0200 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.931+0200 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin plugin=cnitool
août 04 22:38:11 nomad nomad[12545]:   error=
août 04 22:38:11 nomad nomad[12545]:   | Unrecognized remote plugin message:
août 04 22:38:11 nomad nomad[12545]:   | This usually means
août 04 22:38:11 nomad nomad[12545]:   |   the plugin was not compiled for this architecture,
août 04 22:38:11 nomad nomad[12545]:   |   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:11 nomad nomad[12545]:   |   the plugin is not executable by this process due to file permissions, or
août 04 22:38:11 nomad nomad[12545]:   |   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:11 nomad nomad[12545]:   |
août 04 22:38:11 nomad nomad[12545]:   | Additional notes about plugin:
août 04 22:38:11 nomad nomad[12545]:   |   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:11 nomad nomad[12545]:   |   Mode: -r-xr-xr-x
août 04 22:38:11 nomad nomad[12545]:   |   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:11 nomad nomad[12545]:   |   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:11 nomad nomad[12545]:   |   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:11 nomad nomad[12545]:
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.958+0200 [INFO]  agent.plugin_loader: plugin process exited: plugin_dir=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin path=/nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/nomad-driver-podman pid=12560
août 04 22:38:11 nomad nomad[12545]:     2023-08-04T22:38:11.958+0200 [ERROR] agent: error starting agent:
août 04 22:38:11 nomad nomad[12545]:   error=
août 04 22:38:11 nomad nomad[12545]:   | failed to create plugin loader: failed to initialize plugin loader: failed to fingerprint plugins: 1 error occurred:
août 04 22:38:11 nomad nomad[12545]:   | \t* Unrecognized remote plugin message:
août 04 22:38:11 nomad nomad[12545]:   | This usually means
août 04 22:38:11 nomad nomad[12545]:   |   the plugin was not compiled for this architecture,
août 04 22:38:11 nomad nomad[12545]:   |   the plugin is missing dynamic-link libraries necessary to run,
août 04 22:38:11 nomad nomad[12545]:   |   the plugin is not executable by this process due to file permissions, or
août 04 22:38:11 nomad nomad[12545]:   |   the plugin failed to negotiate the initial go-plugin protocol handshake
août 04 22:38:11 nomad nomad[12545]:   |
août 04 22:38:11 nomad nomad[12545]:   | Additional notes about plugin:
août 04 22:38:11 nomad nomad[12545]:   |   Path: /nix/store/9nj3vfbz0dz3716pids8s250w64sgm9y-nomad-plugins/bin/cnitool
août 04 22:38:11 nomad nomad[12545]:   |   Mode: -r-xr-xr-x
août 04 22:38:11 nomad nomad[12545]:   |   Owner: 0 [root] (current: 994 [nomad])
août 04 22:38:11 nomad nomad[12545]:   |   Group: 0 [root] (current: 992 [nomad])
août 04 22:38:11 nomad nomad[12545]:   |   ELF architecture: EM_X86_64 (current architecture: amd64)
août 04 22:38:11 nomad nomad[12545]:   |
août 04 22:38:11 nomad nomad[12545]:   |
août 04 22:38:11 nomad nomad[12545]:
août 04 22:38:11 nomad systemd[1]: nomad.service: Main process exited, code=exited, status=1/FAILURE
août 04 22:38:11 nomad systemd[1]: nomad.service: Failed with result 'exit-code'.
août 04 22:38:11 nomad systemd[1]: nomad.service: Unit process 9627 (nomad) remains running after unit stopped.
août 04 22:38:11 nomad systemd[1]: nomad.service: Consumed 108ms CPU time, no IO, received 8.8K IP traffic, sent 1018B IP traffic.
août 04 22:38:14 nomad systemd[1]: nomad.service: Scheduled restart job, restart counter is at 3.
août 04 22:38:14 nomad systemd[1]: Stopped Nomad.
août 04 22:38:14 nomad systemd[1]: nomad.service: Consumed 111ms CPU time, no IO, received 8.8K IP traffic, sent 1018B IP traffic.
août 04 22:38:14 nomad systemd[1]: nomad.service: Start request repeated too quickly.
août 04 22:38:14 nomad systemd[1]: nomad.service: Failed with result 'exit-code'.
août 04 22:38:14 nomad systemd[1]: nomad.service: Unit process 9627 (nomad) remains running after unit stopped.
août 04 22:38:14 nomad systemd[1]: Failed to start Nomad.
```
`cat /etc/nixos/nomad.nix` (line causing issue commented, replaced by old one):
```nix
{ config, pkgs, ... }:

{
  virtualisation.podman = {
    enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  services.nomad = {
    enable = true;
    enableDocker = false;

    settings = {

      data_dir = "/var/lib/nomad";

      advertise = {
        http = "192.168.1.138:4646";
        rpc = "192.168.1.138:4647";
        serf = "192.168.1.138:4648";
      };

      bind_addr = "0.0.0.0";

      server = {
        enabled = true;
        bootstrap_expect = 1;
      };

      client = {
        enabled = true;
      };

      plugin."nomad-driver-podman" = {
        config = {
          socket_path = "unix:///run/podman/podman.sock";
        };
      };
    };

    # extraSettingsPlugins = [ pkgs.nomad-driver-podman pkgs.cni ];
    extraSettingsPlugins = [ pkgs.nomad-driver-podman ];

  };

  users.groups.nomad = { };
  users.users.nomad = {
    isSystemUser = true;
    group = "nomad";
    extraGroups = [ "podman" ];
  };

  services.consul = {
    enable = true;
    extraConfig = {
      bind_addr = "127.0.0.1";
      client_addr = "0.0.0.0";
      bootstrap_expect= 1;
      server = true;
      datacenter = "dc1";
    };
  };
}
```
### Additional context
I'm very beginner at using NixOS. I'm also not very familiar with Github issues, I hope you will get all necessary informations here.
If no don't hesitate to ask, I'll provide them as soon as I can.

### Notify maintainers
#### CNI
@offlinehacker
@vdemeester

#### Nomad
@rushmorem
@pradeepchhetri
@maxeaubrey
@techknowlogick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.2441.b7cde1c47b73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247218
