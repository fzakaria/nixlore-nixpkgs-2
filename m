From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 11 Apr 2022 16:25:38 +0000
Message-ID: <119132.rc847518382@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc847241203@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc847241203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r847518382
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -7,17 +7,17 @@
>  , git
>  , cmake
>  , nixosTests
> +, srcOverride ? null

Wouldn't be better to have ` { mobilizonJavaScript, ... }` in the head of `default.nix`, then, when we do `callPackage ./../mobilizon { mobilizonJavaScript = callPackage ../../mobilizon/js.nix { }; };`

so that JS can be overridable if needed at all.
