From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Sun, 23 Jul 2023 22:36:31 +0000
Message-ID: <242467.rc1271570019@nixpkgs.nixlore.dev>
In-Reply-To: <242467.rc1262975730@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.rc1262975730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1271570019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soft-serve.nix b/nixos/modules/services/misc/soft-serve.nix
> @@ -0,0 +1,213 @@
> [...]
> +            # The SSH server configuration.
> +            ssh = {
> +              # The address on which the SSH server will listen.
> +              listen_addr = ":23231";
> +
> +              # The public URL of the SSH server.
> +              # This is the address that will be used to clone repositories.
> +              public_url = "ssh://localhost:23231";

We can just use something in the range of 1024 to 9000 or so. The 5 digit ports are usually pretty wide open for anyone and are not really used by system services.
