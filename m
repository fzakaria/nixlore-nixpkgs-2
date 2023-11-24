From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.66.4 -> 8.4.3 (and then 8.7.1)
Date: Fri, 24 Nov 2023 22:59:20 +0000
Message-ID: <256471.rc1404668560@nixpkgs.nixlore.dev>
In-Reply-To: <256471.patch.cafee671937d@nixpkgs.nixlore.dev>
References: <256471@nixpkgs.nixlore.dev> <256471.patch.cafee671937d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256471#discussion_r1404668560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/heroku/default.nix b/pkgs/development/tools/heroku/default.nix
> @@ -1,12 +1,19 @@
> [...]
> +  hash = "sha256-gbYKA9F3Ue4rcxRhJS4jbIFCEDV2Qy8xEsg0P09eopc=";
> +in
> +stdenv.mkDerivation {
>    pname = "heroku";
> -  version = "7.66.4";
> +  inherit version;
>  
>    src = fetchurl {

```suggestion
  src = fetchzip {
```

I believe this supports `.xz`
