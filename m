From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 10:21:26 +0000
Message-ID: <241973.rc1320740906@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320740906
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -154,7 +197,108 @@ in {
> [...]
> +          description = lib.mdDoc ''
> +            The type of the listener, usually http.
> +          '';
> +        };
> +
> +        tls = mkOption {
> +          type = types.bool;
> +          default = true;

I think we should flip this to `false` for workers only. Took me a moment to figure out why proxying all HTTP routes (that are balanced to multiple workers in case of my setup) from nginx didn't work anymore after deploying this module :sweat_smile: 

I think this is fine because right now you need to run workers on the same machine with this module AFAIU (more on that below).

Or am I missing a particular reason for that default here?
