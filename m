From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: init at 1.4.0
Date: Tue, 25 Oct 2022 14:02:25 +0000
Message-ID: <196937.rc1004532470@nixpkgs.nixlore.dev>
In-Reply-To: <196937.rc1002201988@nixpkgs.nixlore.dev>
References: <196937@nixpkgs.nixlore.dev> <196937.rc1002201988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196937#discussion_r1004532470
X-GitHub-Login: SuperSandro2000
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

> I haven't used these features on my server for three years.

but what happens if those features are unused? If they just sit there and do nothing and have no significant impact on the closure size than having those options here is pointless.

>  but I don't understand where the boundary is in the parameters. Why in some cases we can do that and in some cases we can't.

Ideally we want as little options as possible. Especially options which do not require extra dependencies and have little to no impact on the final output size are not valuable to add unless they disable features which have significant security impact.
