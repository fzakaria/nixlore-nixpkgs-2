From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weston: 11.0.2 -> 12.0.1; clean up; adopt
Date: Fri, 26 May 2023 03:33:04 +0000
Message-ID: <234061.rc1206205493@nixpkgs.nixlore.dev>
In-Reply-To: <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
References: <234061@nixpkgs.nixlore.dev> <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234061#discussion_r1206205493
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,47 +1,58 @@
> [...]
> +    (lib.mesonBool "image-webp" webpSupport)
> +    (lib.mesonBool "pipewire" pipewireSupport)
> +    (lib.mesonBool "remoting" remotingSupport)
> +    (lib.mesonOption "simple-clients" "")
> +    (lib.mesonBool "test-junit-xml" false)
> +    (lib.mesonBool "xwayland" xwaylandSupport)
> +  ] ++ lib.optionals xwaylandSupport [
> +    (lib.mesonOption "xwayland-path" "${xwayland.out}/bin/Xwayland")

we can set `meta.mainProgram` for `xwayland`， then use `lib.getExe xwayland `
