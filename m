From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 23 Jun 2022 15:07:32 +0000
Message-ID: <178507.rc905145127@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r905145127
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitHub, nodejs-16_x, bash, nodePackages }:

I think it is better to use `nodejs` here instead. It should always point to the most recent LTS version.

In case it doesn't build for some reason you can override it at the call site, but it shouldn't be necessary since the currently `nodejs` points to `nodejs-16_x` anyway.
