From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 05 Jul 2020 20:26:57 +0000
Message-ID: <92106.rc449915484@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r449915484
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,51 +101,113 @@ in
> [...]
> +          Useful to merge a file which is better kept out of the Nix store
> +          because it contains sensible data like <literal>rpc-password</literal>.
> +        '';
> +        default = "/dev/null";
> +        example = "/var/lib/secrets/transmission/settings.json";
> +      };
> +
> +      enableSandbox = mkOption {

Oh no... this again? I thought this was meant as a temporary measure for `nginx` and will be removed before next stable release. This option is a bad idea.
