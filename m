From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 14:49:39 +0000
Message-ID: <221692.rc1147688190@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147688190
X-GitHub-Login: ambroisie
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

I don't think that's strictly necessary, but I'll let an actual nixpkgs committer chime in on whether to remove it.
