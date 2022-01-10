From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nix-serve:_cannot_determine_user=E2=80=99s_home_directory?=
Date: Mon, 10 Jan 2022 07:23:21 +0000
Message-ID: <154260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154260
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the nix-serve module, nix-serve responds with an internal server error when any .narinfo resource is requested.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.nix-serve.enable = true`
2. `nix-build '<nixpkgs>' -A hello`
2. `curl http://localhost:5000/bn2zlzs294rkxxjvx7153akgbwxpzi96.narinfo`
3. Observe that the server returns HTTP 500
4. Observe that nix-serve logs `cannot determine user's home directory at /nix/store/70q6vzakmlvxgxk8qaw3ljp4r8adh4pj-nix-serve-0.2-e4675e3/libexec/nix-serve/nix-serve.psgi line 26.`

### Expected behavior
nix-serve should return the requested narinfo.

### Additional context
This appears to be related to the use of a systemd dynamic user in the service configuration. nix-serve (or rather the Nix Perl-module it pulls in) appears to expect that `HOME` is set. When setting `systemd.services.nix-serve.environment.HOME = "/";`, the problem no longer manifests.

### Notify maintainers
@Mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-21.05.4255.d5b65f812cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154260
