From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: set mainProgram and pass-with-extentions's name to pass
Date: Sat, 10 Sep 2022 00:38:39 +0000
Message-ID: <190269.rc967554361@nixpkgs.nixlore.dev>
In-Reply-To: <190269.rc967538219@nixpkgs.nixlore.dev>
References: <190269@nixpkgs.nixlore.dev> <190269.rc967538219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190269#discussion_r967554361
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -31,7 +31,8 @@ let
>        selected = [ pass ] ++ extensions passExtensions
>          ++ lib.optional tombPluginSupport passExtensions.tomb;
>      in buildEnv {
> -      name = "pass-extensions-env";
> +      # lib.getExe looks for name, so we keep it the same as mainProgram
> +      name = "pass";

No, they are two different derivations. This one is in `passthru` of the `pass` derivation.
