From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 17:59:40 +0000
Message-ID: <255023.rc1365923663@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1365489643@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1365489643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1365923663
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-w"
> +    "-s"
> +    "-X tailscale.com/version.longStamp=${version}"
> +    "-X tailscale.com/version.shortStamp=${version}"
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    mv $out/bin/nginx-auth $out/bin/tailscale.nginx-auth

It's how [upstream refers to it](https://github.com/tailscale/tailscale/blob/35376d52d48f9bcc585960c3e5eefc92a51d251e/cmd/nginx-auth/tailscale.nginx-auth.service#L7).
