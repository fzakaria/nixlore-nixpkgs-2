From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Fri, 02 Dec 2022 12:33:50 +0000
Message-ID: <199731.rc1038100385@nixpkgs.nixlore.dev>
In-Reply-To: <199731.rc1017875624@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev> <199731.rc1017875624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#discussion_r1038100385
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -211,6 +232,28 @@ in
> [...]
> +        '';
> +      }
> +      {
> +        assertion = !((builtins.hasAttr "Pinning" cfg.settings) && (builtins.hasAttr "RemoteServices" cfg.settings.Pinning));
> +        message = ''
> +          You can't set services.kubo.settings.Pinning.RemoteServices
> +          as it would result in an error message when the daemon starts:
> +          "Error: cannot add or remove remote pinning services with 'config replace'".

Good suggestion.
