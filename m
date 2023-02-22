From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 04:16:29 +0000
Message-ID: <217402.rc1113808988@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113734448@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113734448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113808988
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "Active window border replacement for window managers.";
> +    homepage = "https://github.com/deter0/xborder";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ elnudev ];
> +    platforms = platforms.linux;
> +  };

I understand the issue with having a `with` at the beginning of the derivation, but I'm still a bit confused what the problem is with using `with lib;` in `meta`. It's only a small set and almost all of the properties' values are inside `lib`, so it doesn't seem to me like there would be any downsides of using it there. What's the advantage of omitting it?
