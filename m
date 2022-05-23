From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us killed by SIGILL
Date: Mon, 23 May 2022 16:51:55 +0000
Message-ID: <174147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174147
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I notice zoom-us from nixpkgs-unstable gets killed by SIGILL shortly after the application window is shown. This does not occur when running zoom-us from NixOS 21.11.

A strace ends with the following output:
```
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f3f8f5caa10) = 2145086
write(2, "Start subprocess: /nix/store/h78js36whvrbgcaz5nrmr0i9byxppaad-zoom-5.10.4.2845/opt/zoom/zoom sucessfully,  process pid: 2145086 \n", 129) = 129
wait4(-1, 0x7ffc19443d5c, 0, NULL)      = 2145086
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_KILLED, si_pid=2145086, si_uid=1000, si_status=SIGILL, si_utime=47, si_stime=53} ---
write(2, "zoom was exited due to a handled signal: 4 \n", 44) = 44
write(2, "ZoomLauncher exit.\n", 19)    = 19
```
### Steps To Reproduce

Observe that the zoom process is killed by SIGILL shortly after the application window is shown.
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs\#zoom-us
```
### Expected behavior

The Zoom application proceeds to run without crashing.

### Notify maintainers

@danbst @tadfisher  @doronbehar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.41, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11, nixos-unstable"`
 - channels(seb): `"home-manager, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174147
