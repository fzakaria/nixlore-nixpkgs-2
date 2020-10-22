From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: 2019.3.46 -> 2020.2.43
Date: Thu, 22 Oct 2020 01:04:19 +0000
Message-ID: <95530.rc509820156@nixpkgs.nixlore.dev>
In-Reply-To: <95530.rc509630348@nixpkgs.nixlore.dev>
References: <95530@nixpkgs.nixlore.dev> <95530.rc509630348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95530#discussion_r509820156
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,208 @@
> [...]
> +  # https://github.com/CoatiSoftware/Sourcetrail/blob/master/script/update_java_indexer.sh
> +  installJavaIndexer = writeScript "update_java_indexer.sh" ''
> +    #!${stdenv.shell}
>  
> -    mv -v setup/share $out
> -    mv -v data/gui/icon/logo_1024_1024.png $out/share/icons/sourcetrail.png
> -    mv -v data/gui/icon/project_256_256.png $out/share/icons/project-sourcetrail.png
> +    cd "$(dirname "$0")/.."

This is a measure to make sure we know the working directory, since this script is called from the upstream installer.
