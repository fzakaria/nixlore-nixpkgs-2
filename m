From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 21 Jul 2023 13:28:55 +0000
Message-ID: <236041.rc1270678167@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.732d177c0c58@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.732d177c0c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1270678167
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/WayfireWM/wayfire-plugins-extra";
> +    description = "Additional plugins for Wayfire";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rewine ];
> +    platforms = platforms.unix;
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/WayfireWM/wayfire-plugins-extra";
    description = "Additional plugins for Wayfire";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ rewine ];
    inherit (wayfire.meta) platforms;
  };
```
