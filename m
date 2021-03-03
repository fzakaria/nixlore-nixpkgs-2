From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Wed, 03 Mar 2021 15:13:49 +0000
Message-ID: <113940.rc586500078@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r586500078
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee-clef.nix b/nixos/modules/services/networking/bee/bee-clef.nix
> @@ -0,0 +1,196 @@
> [...]
> +        '';
> +      };
> +
> +      instanceCount = mkOption {
> +        type = types.ints.unsigned;
> +        default = if config.services.bee.settings.clef-signer-enable or false
> +                  then config.services.bee.instanceCount
> +                  else 0;

@SuperSandro2000 is this above valid, or "legal"? it works, and does what i want, but it breaks the compilation of the manual. i'm out of ideas how else to do this. i could merge the two services into one file/namespace, but that would hurt readability... i'd need to isolate a lot of names, like `dataDir`.

```
$ nix-build nixos/release.nix --show-trace -A manual.x86_64-linux
error: while evaluating anonymous function at /media/store/work/nixos/nixpkgs/nixos/release.nix:92:49, called from /media/store/work/nixos/nixpkgs/lib/attrsets.nix:310:43:
while evaluating 'hydraJob' at /media/store/work/nixos/nixpkgs/lib/customisation.nix:171:14, called from /media/store/work/nixos/nixpkgs/nixos/release.nix:92:57:
while evaluating the attribute 'drvPath' at /media/store/work/nixos/nixpkgs/lib/customisation.nix:188:13:
while evaluating the attribute 'drvPath' at /media/store/work/nixos/nixpkgs/lib/customisation.nix:155:13:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-html' at /media/store/work/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'manual-olinkdb' at /media/store/work/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-combined' at /media/store/work/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'generated-docbook' at /media/store/work/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'options-docbook.xml' at /media/store/work/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'substFunction' at /media/store/work/nixos/nixpkgs/nixos/lib/make-options-doc/default.nix:28:19, called from /media/store/work/nixos/nixpkgs/nixos/lib/make-options-doc/default.nix:37:54:
while evaluating the attribute 'default' at /media/store/work/nixos/nixpkgs/lib/options.nix:187:44:
while evaluating 'scrubOptionValue' at /media/store/work/nixos/nixpkgs/lib/options.nix:206:22, called from /media/store/work/nixos/nixpkgs/lib/options.nix:187:54:
while evaluating 'isDerivation' at /media/store/work/nixos/nixpkgs/lib/attrsets.nix:323:18, called from /media/store/work/nixos/nixpkgs/lib/options.nix:207:8:
while evaluating the attribute 'default' at /media/store/work/nixos/nixpkgs/nixos/modules/services/networking/bee/bee-clef.nix:100:9:
while evaluating the attribute 'services.bee.settings.clef-signer-enable' at undefined position:
while evaluating 'g' at /media/store/work/nixos/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /media/store/work/nixos/nixpkgs/lib/modules.nix:139:72, called from /media/store/work/nixos/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /media/store/work/nixos/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `services.bee.settings':
while evaluating the attribute 'mergedValue' at /media/store/work/nixos/nixpkgs/lib/modules.nix:544:5:
The option `services.bee.settings' is used but not defined.
```
