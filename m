From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktunnel: init at 1.4.8
Date: Thu, 30 Jun 2022 14:00:31 +0000
Message-ID: <179416.rc911065033@nixpkgs.nixlore.dev>
In-Reply-To: <179416.rc908134289@nixpkgs.nixlore.dev>
References: <179416@nixpkgs.nixlore.dev> <179416.rc908134289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179416#discussion_r911065033
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ktunnel/default.nix b/pkgs/applications/networking/cluster/ktunnel/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, buildGoModule, fetchFromGitHub }:
> +let
> +  version = "1.4.8";

it needs to be inside the derivation and inside fetchFromGithub, so I would need to use `rec`. 
I don't like rec because you need to think to understand where one attribute is being used
