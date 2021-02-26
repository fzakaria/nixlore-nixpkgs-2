From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 07:42:23 +0000
Message-ID: <114297.rc583440397@nixpkgs.nixlore.dev>
In-Reply-To: <114297.rc583346983@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.rc583346983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583440397
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -21,6 +21,11 @@ let
>      propagatedBuildInputs = [ perlPackages.IOPipely Mojolicious-8-35 ];
>    };
>  
> +  perl' = perl.withPackages (p:
> +    [ Mojolicious-8-35 MojoIOLoopForkCall-0-20
> +      p.TAPParserSourceHandlerpgTAP p.IOPipely

Oh right, thank you for the remainder. Fixed it.
