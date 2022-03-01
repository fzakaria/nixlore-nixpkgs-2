From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Tue, 01 Mar 2022 16:32:18 +0000
Message-ID: <161855.rc816939210@nixpkgs.nixlore.dev>
In-Reply-To: <161855.rc816428396@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev> <161855.rc816428396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#discussion_r816939210
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misskey/default.nix b/pkgs/servers/misskey/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    yarn build
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/packages/client
> +    ln -s /var/lib/misskey $out/files
> +    ln -s /etc/misskey $out/.config

Yes, I thought about that, but wasn't there some security concerns with envsubst because users might be able to read the process' environment from /proc?
