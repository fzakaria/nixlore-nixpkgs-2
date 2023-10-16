From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 16 Oct 2023 09:09:45 +0000
Message-ID: <244941.rc1360359224@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1359834330@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1359834330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1360359224
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1028,45 +227,91 @@ in
> [...]
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          # Required for connecting to database sockets,
> +          # and listening to unix socket at `cfg.settings.path`
> +          "AF_UNIX"
> +        ];

If the latter limits egress, I think it might introduce some problems if we're not careful. Hedgedoc will probably need to be able to connect to a database and S3-complicant blob storage. Not sure if there's any serverside requests to libravatar for profile pics or to anywhere when generating pdfs, in which case this is probably impossible.

The socket bind stuff seems good though!
