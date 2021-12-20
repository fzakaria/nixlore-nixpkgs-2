From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octoprint not building on unstable/master
Date: Mon, 20 Dec 2021 20:28:01 +0000
Message-ID: <151456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151456
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Octoprint can't build on unstable due to a conflict of the required version for `click`.
octoprint [has an override for `click-7.1.2`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/octoprint/default.nix#L30), while the dependency `sentry-sdk` requires (due to `celery-5.2.1`) `click<9.0,>=8.0`.

### Steps To Reproduce
```console
nix-build '<nixpkgs>' -A octoprint
```
### Expected behavior
Octoprint builds successfully

### Additional context

I ran a `git bisect` between 54c0954df4cd6f6feb6d2bb3a57c2e950ebd4bb2 and 3d20b6a4712399d900cc4b7923be05dd896f5dc3 (known good) , the first bad commit was f56b127d07ef5632aae1b721d0e2db2f9682375d

I suspect that it's necessary to pin the additional dependencies `sentry-sdk` (and maybe some more), too, but I'm not that experienced with packaging python packages.

### Notify maintainers

@fabaff made the first bad commit

Octoprint maintainers: @abbradar @gebner @WhittlesJr

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"home-manager, nixos-22.05pre339530.8021ed20904, nixos-hardware, nixos-mailserver, nur"`
 - channels(richard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.octoprint
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151456
