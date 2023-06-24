From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 24 Jun 2023 10:44:07 +0000
Message-ID: <221318.rc1240702773@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.190886c5cca5@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.190886c5cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1240702773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/wrapper.nix b/pkgs/servers/matrix-synapse/wrapper.nix
> @@ -0,0 +1,44 @@
> [...]
> +    done;
> +  '';
> +
> +  passthru = {
> +    unwrapped = matrix-synapse-unwrapped;
> +
> +    # for backward compatibility
> +    inherit (matrix-synapse-unwrapped) plugins tools;

Added so references to `matrix-synapse.{tools,plugins}` don't break.
