From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hheretic: init at 0.2.3
Date: Thu, 27 Jul 2023 01:01:32 +0000
Message-ID: <245626.rc1275621203@nixpkgs.nixlore.dev>
In-Reply-To: <245626.patch.443642ecc066@nixpkgs.nixlore.dev>
References: <245626@nixpkgs.nixlore.dev> <245626.patch.443642ecc066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245626#discussion_r1275621203
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hheretic/default.nix b/pkgs/games/hheretic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Linux port of Raven Game's Heretic";
> +    homepage = "https://hhexen.sourceforge.net/hhexen.html";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ moody ];
> +  };

```suggestion
  meta = {
    description = "Linux port of Raven Game's Heretic";
    homepage = "https://hhexen.sourceforge.net/hhexen.html";
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ moody ];
    inherit (SDL.meta) platforms;
  };
```
