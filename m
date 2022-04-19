From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 19 Apr 2022 08:44:23 +0000
Message-ID: <161788.rc852765845@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r852765845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -33,14 +51,17 @@ mkDerivation rec {
>  
>    postPatch = ''
>      sed -e "s,/usr/bin/calamares,$out/bin/calamares," \
> -        -i calamares.desktop \
>          -i com.github.calamares.calamares.policy
>  
> +    sed -e "s,pkexec calamares,calamares," \

Would be nice to add a comment to not have it lost among the path fixes.
