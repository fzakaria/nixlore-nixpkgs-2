From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It is necessary to set enableUtils to be true in `uhd`
Date: Wed, 20 Oct 2021 14:29:31 +0000
Message-ID: <142366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142366
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
for the package uhd, it is necessary to set `enableUtils` to be `true`

### Steps To Reproduce
The package can be install normally, but the necessary utilities `uhd_usrp_probe` and `uhd_image_loader` are missing, which is necessary for initializing a usrp device.

### Expected behavior
A clear and concise description of what you expected to happen.
in the file
i.e., [`pkgs/applications/radio/uhd/default.nix`](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/radio/uhd/default.nix#L14)
Line 14, the option `enableUtils` should be set to `true` so that the necessary utilities will be installed into the system.

It is also better that set `enableExamples` to be `true`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.05.3761.93ca5ab64f7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05"`
 - channels(astrojhgu): `"android"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142366
