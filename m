From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.3 -> 1.7.4
Date: Sat, 12 Jun 2021 16:14:30 +0000
Message-ID: <126616.rc650408616@nixpkgs.nixlore.dev>
In-Reply-To: <126616.patch.9b794eb21af8@nixpkgs.nixlore.dev>
References: <126616@nixpkgs.nixlore.dev> <126616.patch.9b794eb21af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126616#discussion_r650408616
X-GitHub-Login: SuperSandro2000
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

Can we stop adding new asserts and ``? null`` like this? If you remove the ``? null from inputs we don't need the assert because nixpkgs actually checks if a package is null. In this usecase it is just extra syntactic sugar which breaks some overwrites.
