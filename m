From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-sct: 20180605-eb1e851 -> unstable-2022-01-32
Date: Tue, 31 May 2022 12:27:31 +0000
Message-ID: <175451.rc885575320@nixpkgs.nixlore.dev>
In-Reply-To: <175451.rc885556561@nixpkgs.nixlore.dev>
References: <175451@nixpkgs.nixlore.dev> <175451.rc885556561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175451#discussion_r885575320
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/go-sct/default.nix b/pkgs/tools/X11/go-sct/default.nix
> @@ -1,27 +1,33 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
>  
>    meta = with lib; {
>      description = "Color temperature setting library and CLI that operates in a similar way to f.lux and Redshift";
> +    homepage = "https://github.com/d4l3k/go-sct";
>      license = licenses.mit;
>      maintainers = with maintainers; [ cstrahan ];
>      platforms = platforms.linux ++ platforms.windows;

Not necessary. Maybe we could just remove this line.

Per `buildGoModule`

```
    meta = {
      # Add default meta information
      platforms = go.meta.platforms or lib.platforms.all;
    } // meta // {
      # add an extra maintainer to every package
      maintainers = (meta.maintainers or []) ++
                    [ lib.maintainers.kalbasit ];
    };
```
