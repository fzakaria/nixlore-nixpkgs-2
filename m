From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sov: init at 0.63
Date: Fri, 06 May 2022 23:42:41 +0000
Message-ID: <170459.rc867267963@nixpkgs.nixlore.dev>
In-Reply-To: <170459.patch.491c958faf37@nixpkgs.nixlore.dev>
References: <170459@nixpkgs.nixlore.dev> <170459.patch.491c958faf37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170459#discussion_r867267963
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  # Need <linux/limits.h> in addition to <limits.h>
> +  patchPhase = ''
> +    find . -type f -iname "*.c" -exec sed -i.bak '/limits.h/a #include <linux/limits.h>' "{}" +;
> +  '';
> +
> +  outPath = ["bin" "share" ];

```suggestion
  outPath = [ "bin" "share" ];
```
