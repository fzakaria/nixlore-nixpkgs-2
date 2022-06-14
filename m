From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 11:03:32 +0000
Message-ID: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`GOPROXY=off` is set when building nix packages to avoid `go` itself from performing any network access to fetch new versions and alike.

gopls seems to somehow "retain" this value; even when using `GOPROXY=direct gopls`, it still uses value `off`. I think maybe this value is baked into the binary at build time...?

When trying to perform code navigations, it errors:

```
gopls: 0: err: exit status 1: stderr: go: github.com/adrg/xdg@v0.3.3: module lookup disabled by GOPROXY=off                  
go: github.com/adrg/xdg@v0.3.3: module lookup disabled by GOPROXY=off
```

Note that this affects `gopls` at runtime; module resolution is necessary for things like code navigation.

### Steps To Reproduce

- Set up any code editor (e.g.: neovim) to run `gopls` for go code.
- Open a codebase which uses _any_ external module.
- Try to execute a "go to definition".

### Expected behavior

Should work.

### Additional context

### Notify maintainers

@mic92 @rski @SuperSandro2000 @zimbatm

### Metadata

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.2-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(hugo): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/hugo/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177632
