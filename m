From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: remove reference to gcc
Date: Thu, 21 Mar 2024 01:16:42 +0000
Message-ID: <152976.rc1533121272@nixpkgs.nixlore.dev>
In-Reply-To: <152976.patch.022facde9a9c@nixpkgs.nixlore.dev>
References: <152976@nixpkgs.nixlore.dev> <152976.patch.022facde9a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152976#discussion_r1533121272
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  postInstall = ''
> +    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)

Hi! Do we know why the reference was there in the first place?
