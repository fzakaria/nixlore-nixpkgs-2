From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abuild: init at 3.7.0
Date: Sun, 29 Aug 2021 16:11:20 +0000
Message-ID: <136089.rc698037584@nixpkgs.nixlore.dev>
In-Reply-To: <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
References: <136089@nixpkgs.nixlore.dev> <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136089#discussion_r698037584
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Alpine Linux build tools";
> +    homepage    = "https://gitlab.alpinelinux.org/alpine/abuild";
> +    license     = licenses.gpl2Only;
> +    maintainers = with maintainers; [ onny ];
> +    platforms   = with platforms; unix;

not sure if `gpl2Only` is right here, upstream license has an openssl exception
```suggestion
    homepage = "https://gitlab.alpinelinux.org/alpine/abuild";
    license = licenses.gpl2Only;
    maintainers = with maintainers; [ onny ];
    platforms = platforms.unix;
```
