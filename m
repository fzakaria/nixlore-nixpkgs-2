From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Sat, 04 Feb 2023 22:58:06 +0000
Message-ID: <212712.rc1096596452@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1096596452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,126 @@
> [...]
> +      cp "$icon" "$dir"/${common.icon}.png
> +    done
> +    popd
> +  '';
> +
> +  meta = common.meta // (with lib; {
> +    maintainers = with maintainers; [ amarshall kiwi ];
>      platforms = [ "x86_64-linux" ];

Shouldn't it support more platforms? You could relax this to `platforms.unix` to at least see what ofborg has to say about it.
