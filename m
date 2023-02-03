From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Fri, 03 Feb 2023 20:52:14 +0000
Message-ID: <211855.rc1096274711@nixpkgs.nixlore.dev>
In-Reply-To: <211855.rc1096181309@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.rc1096181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1096274711
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/disable-module-with-key.nix b/lib/tests/modules/disable-module-with-key.nix
> @@ -0,0 +1,34 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption types;
> +
> +  moduleWithKey = {
> +    key = __curPos.file + "#moduleWithKey";

It's actually not a builtin but a keyword, as a primop wouldn't have enough context, but fair enough.
