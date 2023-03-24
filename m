From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 15:17:02 +0000
Message-ID: <221692.rc1147728138@nixpkgs.nixlore.dev>
In-Reply-To: <221692.rc1147688190@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.rc1147688190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147728138
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/default.nix b/pkgs/applications/graphics/gscreenshot/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, x11Support ? true
> +}:
> +
> +assert waylandSupport ->
> +(grim != null && slurp != null && wl-clipboard != null);
> +
> +assert x11Support ->
> +(scrot != null && slop != null && xclip != null && python3Packages.xlib != null);

they're not. it can be safely assumed that package arguments and package set members are not `null` (unless darwin is involved, which isn't the case here), and folks explicitly overriding arguments to `null` is not something we usually check for. having the two `${x}Support` options is totally sufficient.
