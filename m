From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 19 Oct 2023 12:59:25 +0000
Message-ID: <255023.rc1365489643@nixpkgs.nixlore.dev>
In-Reply-To: <255023.patch.025869fa6d94@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.patch.025869fa6d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1365489643
X-GitHub-Login: h7x4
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

Is there a reason behind this choice? This command name almost looks like a typo.
