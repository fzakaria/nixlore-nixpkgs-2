From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Mon, 31 May 2021 06:12:46 +0000
Message-ID: <124589.rc642233741@nixpkgs.nixlore.dev>
In-Reply-To: <124589.rc641997367@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.rc641997367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r642233741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -22,9 +23,23 @@ let
> [...]
> +  net-conflist = pkgs.runCommand "87-podman-bridge.conflist" {
> +    nativeBuildInputs = [ pkgs.jq ];
> +    extraPlugins = builtins.toJSON cfg.defaultNetwork.extraPlugins;
> +    jqScript = ''
> +      . + { "plugins": (.plugins + $extraPlugins) }
> +    '';
> +  } ''
> +    jq <${pkgs.podman-unwrapped.src}/cni/87-podman-bridge.conflist \

The source derivation wasn't part of the output closure, but it's a good change nonetheless. With your pr, NixOS users won't have to download the podman sources for this one file.
