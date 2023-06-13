From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Services keep running after main process exit
Date: Tue, 13 Jun 2023 16:48:35 +0000
Message-ID: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Descriptions
Services with `ExitType=main` (the default) keep running after the main process has exited while other processes are still running in the cgroup.
This is probably a systemd bug.

### Expected behavior
The service should exit after the main process has exited.

### Affected versions
NixOS 23.05 (systemd 253.5)
nixos-unstable (systemd 253.3) is not affected

cc @NixOS/systemd

### Reproduce
```bash
read -d '' src <<'EOF' || true
{
  containers.test = {
    privateNetwork = true;
    config = {
      systemd.services.show-bug = {
        wantedBy = [ "multi-user.target" ];
        script = ''
          /run/current-system/systemd/bin/systemctl --version
          sleep infinity &
        '';
      };
    };
  };
}
EOF
# NixOS 23.05 as of 2023-06-13
rev=bb8b5735d6f7e06b9ddd27de115b0600c1ffbdb4
# This succeeds
# nixpkgs-unstable 23.05 as of 2023-06-13
# rev=7e63eed145566cca98158613f3700515b4009ce3
extra-container shell --nixpkgs-path "fetchTarball https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" -E "$src" --run c systemctl status show-bug
```
Output (note that Main PID has exited):
```
● show-bug.service
     Loaded: loaded (/etc/systemd/system/show-bug.service; enabled; preset: enabled)
     Active: active (running) since Tue 2023-06-13 18:47:08 CEST; 219ms ago
    Process: 251 ExecStart=/nix/store/dcpr73x3q2lydq8fvlybn38c0sbsw30d-unit-script-show-bug-start/bin/show-bug-start (code=exited, status=0/SUCCESS)
   Main PID: 251 (code=exited, status=0/SUCCESS)
         IO: 316.0K read, 0B written
      Tasks: 1 (limit: 7661)
     Memory: 560.0K
        CPU: 5ms
     CGroup: /system.slice/show-bug.service
             └─258 sleep infinity
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237591
