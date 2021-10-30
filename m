From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Sat, 30 Oct 2021 08:26:30 +0000
Message-ID: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The current documentation suggests to use the `multi-user.target` as `wantedBy` for user services. Some people who do not really know systemd just use this suggestion and am wondering about their services not beeing started.

A better example for user-units would be `default.target` or `graphical-session.target`, the same value could then be used as the default for user-units.

### Steps To Reproduce

1. Read the description for any of the `wantedBy` option within the `systemd.user` option hierarchy.
2. Use `multi-user.target` as its value as suggested
3. see how your service is not started, not even after a new login

### Expected behavior

Have a proper default communicated, that would actually cause the service beeing started with the users session, like `default.target` or `graphical-session.target`

### Notify maintainers

No maintainers listed, therefore mentioning the last 5 contributors to the file linked by the option from https://search.nixos.org/options

* @hyperfekt 
* @gebner 
* @peterhoeg 
* @grahamc 
* @roberth 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211028_0d00dd6`
 - channels(nmelzer): `"nixpkgs-21.11pre293089.1c2986bbb80"`
 - channels(root): `"nixos-21.05.3021.8b0b81dab17"`
 - nixpkgs: `/home/nmelzer/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: []
# a list of nixos modules affected by the problem
module:
- system/boot/systemd.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143811
