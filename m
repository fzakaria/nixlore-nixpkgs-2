From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Fri, 03 Sep 2021 08:20:30 +0000
Message-ID: <136489.rc701698432@nixpkgs.nixlore.dev>
In-Reply-To: <136489.rc701672385@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.rc701672385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r701698432
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/frosty/default.nix b/pkgs/development/nim-packages/frosty/default.nix
> @@ -0,0 +1,8 @@
> +{ fetchFromGitHub }:
> +
> +fetchFromGitHub {

I would leave `fetchFromGitHub`where it already is. `fetchNimble` is a hack, it fetches every dependency of the requested package and then throws them away. It should yield the same hash as `fetchFromGitHub`, so the two are interchangeable.
