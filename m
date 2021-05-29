From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sat, 29 May 2021 23:56:57 +0000
Message-ID: <124589.rc641997367@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641997367
X-GitHub-Login: zowoq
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

This looks to be adding the podman source to the system closure, using `copyFile` avoided this . I'll open a PR installing it in the package so the source isn't needed.

https://github.com/NixOS/nixpkgs/pull/124921
