From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 10:34:24 +0000
Message-ID: <249860.rc1299169313@nixpkgs.nixlore.dev>
In-Reply-To: <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299169313
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GoXLR-on-Linux";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "vvaKCsqncRhag8IrS0AIfNqNHGU2WIvFaYISEVfUB2Y=";
> +  };
> +
> +  LIBCLANG_PATH = "${llvmPackages_11.libclang.lib}/lib";

I think there's the `rustPlatform.bindgenHook` which could be used instead. Did you try it?
