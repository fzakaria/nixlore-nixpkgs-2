From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 15:26:45 +0000
Message-ID: <91342.rc449083232@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc449070016@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc449070016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r449083232
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      --replace "tokenizers-python" "tokenizers"
> +  '';
> +
> +  buildPhase = ''
> +    maturin build --release --manylinux off
> +  '';
> +
> +  installPhase = ''

That does not seem to work. Since `buildRustPackage` already defines `installPhase`, the hook skip defining the installPhase:

```
if [ -z "${dontUsePipInstall-}" ] && [ -z "${installPhase-}" ]; then
```

I guess we could call `pipInstallPhase()` from `installPhase`. What do you think, is it better to keep as-is or do that?
