From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow enabling QUIC packet routing using eBPF
Date: Tue, 12 Sep 2023 13:09:14 +0000
Message-ID: <254440.rc1323019196@nixpkgs.nixlore.dev>
In-Reply-To: <254440.patch.64fe8c929292@nixpkgs.nixlore.dev>
References: <254440@nixpkgs.nixlore.dev> <254440.patch.64fe8c929292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254440#discussion_r1323019196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1125,6 +1139,14 @@ in
> [...]
>        }
>  
> +      {
> +        assertion = cfg.package.pname != "nginxQuic" -> !(cfg.enableQuicBPF);
> +        message = ''
> +          services.nginx.enableQuicBPF requires using nginxQuic package,
> +          which can be achieved by setting `services.nginx.package = pkgs.nginxQuic;`.
> +        '';

Should we also assert that at least nginx 1.25 is used? 1.24 does not support this option despite having initial quic support
