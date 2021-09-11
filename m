From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Sat, 11 Sep 2021 17:51:41 +0000
Message-ID: <137247.rc706641149@nixpkgs.nixlore.dev>
In-Reply-To: <137247.rc706624415@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.rc706624415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r706641149
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    substituteInPlace providers/vendor.conf \
> +      --replace "provider = riseup" "provider = ${provider}"
> +
> +    patchShebangs gui/build.sh
> +    wrapPythonProgramsIn branding/scripts
> +  '';
> +
> +  nativeBuildInputs = [

@happysalada, I don't think it's reliable to compare Debian's dependencies and Brew's dependencies: a single Brew package may provide the same content provided by multiple Debian packages.
I've read the `Makefile` to see whether the building toolchain would be significantly different on `darwin` and those `darwin`-specific rules appear to be mostly about building an installer (dmg image), but I guess that with Nixpkgs we would not need such installer. But I don't know `darwin` so I may be wrong.
Best is to make it work on `darwin` if you can, and then see if some dependencies are superfluous or broken but optional there.
You may use a developing cycle based upon:

```
rm -rf source
nix -L develop -f . riseup-vpn
unpackPhase
cd source
patchPhase
eval "$buildPhase" || echo ERROR
[hack ... hack ... hack]
```
And that would be `nix -L build -f . riseup-vpn` to get the final `./result/`.
Do not hesitate to post the errors you cannot overcome here, so I can see if I can help.
