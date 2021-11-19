From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Fri, 19 Nov 2021 16:44:42 +0000
Message-ID: <144553.rc753357461@nixpkgs.nixlore.dev>
In-Reply-To: <144553.patch.3d47865f7fe8@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.patch.3d47865f7fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753357461
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-conduit.nix b/nixos/tests/matrix-conduit.nix
> @@ -0,0 +1,98 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        virtualHosts.${name} = {
> +          enableACME = false;
> +          forceSSL = false;
> +          enableSSL = false;
> +
> +          locations."/_matrix" = {

To follow upstream (https://gitlab.com/famedly/conduit/-/blob/next/DEPLOY.md#nginx) and prevent people from copying non-working configuration at least the .well-known config should probably be added.

Edit: actually that link doesn't contain that part of configuration but the original PR does and I had issues without it. (which probably had another root cause - still investigating)
