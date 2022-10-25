From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smokeping server responds with `403 Forbidden`
Date: Tue, 25 Oct 2022 10:02:27 +0000
Message-ID: <197704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197704
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I wanted to try out smokeping, but surfing to `http://localhost:8081/` raised an error 403.

### Steps To Reproduce
 - set `services.smokeping.enable = true` in configuration.nix
 - nixos-rebuild switch
 - surf to http://localhost:8081/

### Expected behavior
When surfing the website, show some useful content


### Additional context
After looking up what the nixos test does, I found out, that I have to surf to `http://localhost:8081/smokeping.fcgi?target=Local` to get the actual content. This is not user friendly. The module should probably have a default configuration that allows using it without having to read the nixos tests.

### Notify maintainers
@erictapen @nh2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.20221020.44fc3cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0pre20221012_12dd8d4`
 - channels(root): `"nixos-22.05pre353535.48d63e924a2"`
 - nixpkgs: `/nix/store/pyq9xfm1ikhd70dfzbg6fywyqgcvly1l-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197704
