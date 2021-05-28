From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Fri, 28 May 2021 09:57:24 +0000
Message-ID: <124589.rc641426621@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641426621
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -22,9 +23,23 @@ let
>      done
>    '';
>  
> +  net-conflist = pkgs.runCommand "87-podman-bridge.conflist" {

This adapts the default config file, as suggested in the `containers/dnsname` [docs](https://github.com/containers/dnsname/blob/master/README_PODMAN.md). This capability is not specific to `dnsname` and can be used for other plugins.

An alternative implementation is to copy the default config into the module as the default. That way we can avoid `jq` in the module. Drift can be prevented by adding a test to make sure our default matches the packaged default.
