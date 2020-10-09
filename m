From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: add enablePAM option
Date: Fri, 09 Oct 2020 14:36:22 +0000
Message-ID: <94040.rc502471855@nixpkgs.nixlore.dev>
In-Reply-To: <94040.rc502218759@nixpkgs.nixlore.dev>
References: <94040@nixpkgs.nixlore.dev> <94040.rc502218759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94040#discussion_r502471855
X-GitHub-Login: KAction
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

Well, upstream build system defaults to "--with-pam", so it is not strictly necessary.
