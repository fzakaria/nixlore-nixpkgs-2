From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud.package doesn't necessarily match nextcloud.extraApps
Date: Tue, 04 Jul 2023 13:35:47 +0000
Message-ID: <241488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241488
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I've tried upgrading nextcloud from 26 to 27 and set
`services.nextcloud.package = pkgs.nextcloud27;`
but on restart got:
```
Jul 04 14:23:24 jedha nextcloud-setup-start[250769]: contacts 5.3.1 enabled
Jul 04 14:23:24 jedha nextcloud-setup-start[250769]: App "News" cannot be installed because it is not compatible with this version of the server.
```
that was because I had forgotten to update the extraApps component.
```
   services.nextcloud.extraApps = with pkgs.nextcloud26Packages.apps; {
```
It's nice that nextcloud could catch it at runtime but the interface could be better to avoid repating the version:
- we could have `  services.nextcloud.extraApps = with pkgs.nextcloud27.apps; { inherit news; }`
or alternatively:
- we could expose the package set in the nextcloud package
- and similarly to other nix modules, pass a function of the package to extraApps instead of a set, eg: `services.nextcloud.extraApps(p : [ p.news p.contact)`

### Notify maintainers

@Ma27 @Misterio77 since you edited the file recently, there does not seem to be official maintainers.

NB: Enabling redis, I've had an error about APUc not being included in php so I think there is something else wrong in the module. I am investigating.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
nixos-unstable 645ff62e09d294a30de823cb568e9c6d68e92606

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241488
