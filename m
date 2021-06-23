From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: fix build of bunnyfetch
Date: Wed, 23 Jun 2021 18:03:59 +0000
Message-ID: <127936.rc657342259@nixpkgs.nixlore.dev>
In-Reply-To: <127936.rc657332488@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev> <127936.rc657332488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936#discussion_r657342259
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -buildGoModule rec {
> -  pname = "bunnyfetch";
> -  version = "unstable-2021-05-24";
> +let buildGoModule116 = buildGoModule.override {
> +  go = buildPackages.go_1_16;
> +};
> +in
> +  buildGoModule rec {

When I run
```
$ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
Without overriding the version of Go I get this:
```

these derivations will be built:
  /nix/store/hvxz4ckckmwdr5kd7bjwazy5jzicp4a2-bunnyfetch-24370338b936bae1ebdefea73e8372ac0b4d2858.drv
building '/nix/store/hvxz4ckckmwdr5kd7bjwazy5jzicp4a2-bunnyfetch-24370338b936bae1ebdefea73e8372ac0b4d2858.drv'...
unpacking sources
unpacking source archive /nix/store/y2z2pwjcvwiav4n3mi45vmpbfraycazm-source
source root is source
patching sources
configuring
building
Building subPackage .
github.com/joho/godotenv
github.com/spf13/pflag
github.com/spf13/cobra
github.com/Rosettea/bunnyfetch/cmd
# github.com/Rosettea/bunnyfetch/cmd
cmd/info_linux.go:17:16: undefined: os.ReadFile
note: module requires Go 1.16
builder for '/nix/store/hvxz4ckckmwdr5kd7bjwazy5jzicp4a2-bunnyfetch-24370338b936bae1ebdefea73e8372ac0b4d2858.drv' failed with exit code 1
error: build of '/nix/store/hvxz4ckckmwdr5kd7bjwazy5jzicp4a2-bunnyfetch-24370338b936bae1ebdefea73e8372ac0b4d2858.drv' failed
```
However, when I override the version of Go (like in the PR) it build successfully. Is there something I'm missing with the requirements?
