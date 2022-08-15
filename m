From: "s-a-c" <s-a-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: insync-v3 does not build because it cannot access a <source> deb
Date: Mon, 15 Aug 2022 15:20:30 +0000
Message-ID: <186805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186805
X-GitHub-Login: s-a-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p insync-v3

### Build log
```
these 2 derivations will be built:
/nix/store/f071pbcgmh7mw9ikqdbhhbv6nnnhdcgv-insync_3.3.5.40925-focal_amd64.deb.drv
/nix/store/jbrh1qr7vqag39iywg7x3a88x1h91715-insync-3.3.5.40925.drv
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
/nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev
copying path '/nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
building '/nix/store/f071pbcgmh7mw9ikqdbhhbv6nnnhdcgv-insync_3.3.5.40925-focal_amd64.deb.drv'...

trying http://s.insynchq.com/builds/insync_3.3.5.40925-focal_amd64.deb
% Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Dload  Upload   Total   Spent    Left  Speed
0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 403
error: cannot download insync_3.3.5.40925-focal_amd64.deb from any mirror
error: builder for '/nix/store/f071pbcgmh7mw9ikqdbhhbv6nnnhdcgv-insync_3.3.5.40925-focal_amd64.deb.drv' failed with exit code 1;
last 7 log lines:
>
> trying http://s.insynchq.com/builds/insync_3.3.5.40925-focal_amd64.deb
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 403
> error: cannot download insync_3.3.5.40925-focal_amd64.deb from any mirror
For full logs, run 'nix log /nix/store/f071pbcgmh7mw9ikqdbhhbv6nnnhdcgv-insync_3.3.5.40925-focal_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/jbrh1qr7vqag39iywg7x3a88x1h91715-insync-3.3.5.40925.drv' failed to build

```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
- system: `"x86_64-linux"`
- host os: `Linux 5.19.0, NixOS, 22.05 (Quokka), 22.05.2467.879121648fe`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05"`
- channels(sylvanus): `"home-manager-22.05.tar.gz"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186805
