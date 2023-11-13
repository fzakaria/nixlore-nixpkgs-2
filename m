From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Mon, 13 Nov 2023 10:08:50 +0000
Message-ID: <233648.rc1390893891@nixpkgs.nixlore.dev>
In-Reply-To: <233648.rc1390617900@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.rc1390617900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1390893891
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,211 @@
> [...]
> +            listen_port = mkOption {
> +              type = port;
> +              description = "Port to use for communication on the Soulseek Network";
> +              default = 50000;
> +            };
> +          };
> +
> +          web = {

As it's considered bad practice to save credentials into the nix store, the module provides an `environmentFile` option for secrets.
Can be for example
```sh
SLSKD_USERNAME=foo
SLSKD_PASSWORD=bar
```
I'd say if they are added, that would mainly be to document what to put in the `environmentFile` instead. what do you think?
