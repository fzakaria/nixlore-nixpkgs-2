From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: add enablePAM option
Date: Fri, 09 Oct 2020 06:41:09 +0000
Message-ID: <94040.rc502218759@nixpkgs.nixlore.dev>
In-Reply-To: <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
References: <94040@nixpkgs.nixlore.dev> <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94040#discussion_r502218759
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -23,6 +24,7 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [
>      (lib.optionalString withTimestamp "--with-timestamp") # to allow the "persist" setting
> +    (lib.optionalString (!withPAM) "--without-pam")
>      "--pamdir=${placeholder "out"}/etc/pam.d"

Should we also gate this with `lib.optionalString withPAM "..."`?
