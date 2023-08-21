From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: init at 0.2.7
Date: Mon, 21 Aug 2023 18:11:53 +0000
Message-ID: <250584.rc1300478995@nixpkgs.nixlore.dev>
In-Reply-To: <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
References: <250584@nixpkgs.nixlore.dev> <250584.patch.40e39142c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250584#discussion_r1300478995
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    longDescription = ''
> +          A handy and simple way to add SSL to your thing running on a VM--be it your personal jupyter
> +          notebook or your team jenkins instance. ssl-proxy autogenerates SSL certs and proxies
> +          HTTPS traffic to an existing HTTP server in a single command.
> +    '';
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [konst-aa];
> +    platforms = lib.platforms.linux;

you can instead put lib in scope under meta

```nix
meta = with lib; {
	license = licenses.mit;
}
```

etc.
