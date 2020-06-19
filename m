From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode: 2.6 -> 2.7
Date: Fri, 19 Jun 2020 15:42:11 +0000
Message-ID: <91097.rc442912782@nixpkgs.nixlore.dev>
In-Reply-To: <91097.patch.ba600f39d85d@nixpkgs.nixlore.dev>
References: <91097@nixpkgs.nixlore.dev> <91097.patch.ba600f39d85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91097#discussion_r442912782
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unicode/default.nix b/pkgs/tools/misc/unicode/default.nix
> @@ -1,26 +1,31 @@
> [...]
>    };
>  
>    postFixup = ''
>      substituteInPlace "$out/bin/.unicode-wrapped" \
>        --replace "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
>    '';
>  
> +  nativeBuildInputs = [ installShellFiles ];

Final nitpick: could you move `nativeBuildInputs` above postFixup, with a blank line between the ucdtxt attribute and the postFixup attribute?
