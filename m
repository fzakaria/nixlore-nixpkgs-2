From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 19:00:43 +0000
Message-ID: <169618.rc855509035@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855509035
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -1,53 +1,40 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";
> -    sha256 = "1RO5yabSNpIz5lWXngMOZ1S2vtnLEkXIj1ZoIinRrQ0=";
> +  sources = {
> +    "x86_64-linux" = fetchurl {
> +      url =
> +        "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";

Could you bring this on the same line as the attribute name? There is not really much reason to have it split – the line will be long either way, and you are trading three extra characters for one extra line.
