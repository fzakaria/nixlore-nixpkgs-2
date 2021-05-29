From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sat, 29 May 2021 23:56:47 +0000
Message-ID: <124589.rc641997365@nixpkgs.nixlore.dev>
In-Reply-To: <124589.rc641426621@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.rc641426621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641997365
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -22,9 +23,23 @@ let
>      done
>    '';
>  
> +  net-conflist = pkgs.runCommand "87-podman-bridge.conflist" {

What you have currently seems like the better option as we (hopefully) shouldn't need to update it unless upstream makes significant changes, copying it and testing for drift may make for more complicated code anyway.
