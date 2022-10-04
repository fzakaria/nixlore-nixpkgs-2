From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 13:41:11 +0000
Message-ID: <194310.rc986882170@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986875026@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986875026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r986882170
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,190 @@
> [...]
> +
> +    meta = with lib; {
> +      description = "A special build of curl that can impersonate Chrome & Firefox";
> +      homepage = "https://github.com/lwthiker/curl-impersonate";
> +      license = with licenses; [ curl mit ];
> +      maintainers = with maintainers; [ deliciouslytyped lilyinstarlight ];
> +      platforms = platforms.unix;
> +      # Seems to need newer SDK for x86_64-darwin and libtool complains about missing "-static" flag on both x86_64-darwin and aarch64-darwin

I would, but I really don't have a Mac personally and don't have the time to debug the libtool issue either. I mostly left the note there in case someone else who wants the package on Darwin can tackle the issue
