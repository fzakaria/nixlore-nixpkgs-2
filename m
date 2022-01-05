From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Wed, 05 Jan 2022 09:38:00 +0000
Message-ID: <153540.rc778673474@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#discussion_r778673474
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/novnc/default.nix b/pkgs/tools/admin/novnc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "VNC client web application";
> +    homepage = "https://novnc.com";
> +    license = with licenses; [ mpl20 ofl bsd3 bsd2 mit ];
> +    maintainers = with maintainers; [ neverbehave ];
> +    platforms = [ ];

This is a server program right? but leaving meta.platforms `[]` implies none of platforms are guarantee/intended to work. This doesn't make any sense. This should be at least `[ "x86_64-linux" ]` as you tested on it. Otherwise this package should be under data to mean the package is not runnable.
