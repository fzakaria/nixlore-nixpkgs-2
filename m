From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.3 -> 1.7.4
Date: Sat, 12 Jun 2021 19:15:50 +0000
Message-ID: <126616.rc650425787@nixpkgs.nixlore.dev>
In-Reply-To: <126616.rc650408616@nixpkgs.nixlore.dev>
References: <126616@nixpkgs.nixlore.dev> <126616.rc650408616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126616#discussion_r650425787
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -13,12 +14,14 @@
> [...]
> -assert dmenuSupport -> dmenu != null
> -                       && xdotool != null
> -                       && x11Support;
> +assert dmenuSupport -> x11Support || waylandSupport;
> +assert dmenuSupport && x11Support
> +  -> dmenu != null && xdotool != null;
> +assert dmenuSupport && waylandSupport
> +  -> dmenu-wayland != null && ydotool != null;

Some of the asserts are strictly necessary, but we can probably get rid of the `? null`s indeed.
