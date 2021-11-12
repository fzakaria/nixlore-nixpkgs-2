From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reveal-md: init at 5.2.0
Date: Fri, 12 Nov 2021 23:25:45 +0000
Message-ID: <144918.rc748638603@nixpkgs.nixlore.dev>
In-Reply-To: <144918.patch.5bb83d04eca6@nixpkgs.nixlore.dev>
References: <144918@nixpkgs.nixlore.dev> <144918.patch.5bb83d04eca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144918#discussion_r748638603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -340,6 +340,20 @@ let
>        '';
>      };
>  
> +    reveal-md = super.reveal-md.override (
> +      if stdenv.isDarwin
> +      then {}
> +      else {

```suggestion
      lib.optionalAttrs (!stdenv.isDarwin) {
```
