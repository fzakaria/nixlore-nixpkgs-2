From: "pleshevskiy" <pleshevskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Sun, 23 Oct 2022 19:31:07 +0000
Message-ID: <196937.rc1002757854@nixpkgs.nixlore.dev>
In-Reply-To: <196937.rc1002201988@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.rc1002201988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1002757854
X-GitHub-Login: pleshevskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, rustPlatform
> +, llvmPackages
> +, clang
> +, fetchFromGitHub
> +, withJemallocAllocator ? true
> +, withChineseTokenizer ? true
> +, ...

I haven't used these features on my server for three years. Maybe someone else doesn't need them either. But they are default features in sonic-server. So I turned them on by default to be expected.

I can remove them as you suggested and I will use overrideAttrs. but I don't understand where the boundary is in the parameters. Why in some cases we can do that and in some cases we can't.
