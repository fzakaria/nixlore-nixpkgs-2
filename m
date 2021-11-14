From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reveal-md: init at 5.2.0
Date: Sun, 14 Nov 2021 21:28:13 +0000
Message-ID: <144918.rc748912046@nixpkgs.nixlore.dev>
In-Reply-To: <144918.rc748911696@nixpkgs.nixlore.dev>
References: <144918@nixpkgs.nixlore.dev> <144918.rc748911696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144918#discussion_r748912046
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -340,6 +340,19 @@ let
>        '';
>      };
>  
> +    reveal-md = super.reveal-md.override (
> +      lib.optionalAttrs (!stdenv.isDarwin) {

It builds successfully for me. I found this pattern for other node apps based on puppeteer in default.nix

I don't know why it doesn't work on linux, but on darwin we can't use the chromium package.
