From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: add enablePAM option
Date: Wed, 07 Oct 2020 06:42:23 +0000
Message-ID: <94040.rc500771550@nixpkgs.nixlore.dev>
In-Reply-To: <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
References: <94040@nixpkgs.nixlore.dev> <94040.patch.99de53b79bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94040#discussion_r500771550
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      (lib.optionalString withTimestamp "--with-timestamp") # to allow the "persist" setting
>      "--pamdir=${placeholder "out"}/etc/pam.d"
> -  ];
> +  ] ++ lib.optional (!enablePAM) "--without-pam";

I'd prefer this went inside the `configureFlags` list, just as `withTimestamp` above.
