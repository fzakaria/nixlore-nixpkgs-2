From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Thu, 04 Jun 2020 03:21:53 +0000
Message-ID: <89310.c638578772@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-638578772
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A lot of packages[1] now have to override dependencies using overrideModAttrs. In my opinion this is a serious regression since we now push the task of solving dependency problems to our package maintainers, previously the build-script was able to do this automatically.

With #89453 we now have 4  instances of overrideModAttrs out of 465 packages, which is pretty good

```
grep overrideModAttrs . -r                                              ~/nixpkgs
./pkgs/applications/networking/mailreaders/aerc/default.nix:  overrideModAttrs = (_: {
./pkgs/development/go-modules/generic/old.nix:, overrideModAttrs ? (_oldAttrs : {})
./pkgs/development/go-modules/generic/old.nix:  args = removeAttrs args' [ "overrideModAttrs" "modSha256" "disabled" ];
./pkgs/development/go-modules/generic/old.nix:  ) // overrideModAttrs modArgs);
./pkgs/development/go-modules/generic/default.nix:, overrideModAttrs ? (_oldAttrs : {})
./pkgs/development/go-modules/generic/default.nix:  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "disabled" ];
./pkgs/development/go-modules/generic/default.nix:  ) // overrideModAttrs modArgs) else "";
./pkgs/development/compilers/tinygo/default.nix:  overrideModAttrs = (_: {
./pkgs/servers/mautrix-whatsapp/default.nix:  overrideModAttrs = _: {
./pkgs/servers/tailscale/default.nix:  overrideModAttrs = (_: {
```

```
grep buildGoModule pkgs -r | wc -l                                      ~/nixpkgs
465
```
