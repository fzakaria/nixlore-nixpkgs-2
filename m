From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: reduce the amount of files information is spread across
Date: Thu, 28 Sep 2023 12:46:20 +0000
Message-ID: <257731.rc1340094168@nixpkgs.nixlore.dev>
In-Reply-To: <257731.patch.300a6fda7724@nixpkgs.nixlore.dev>
References: <257731@nixpkgs.nixlore.dev> <257731.patch.300a6fda7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257731#discussion_r1340094168
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -1,12 +1,13 @@
> [...]
> -{ fetchFromGitHub, applyPatches }: let
> +{ fetchFromGitHub, applyPatches }:
> +applyPatches {
> +  version = "4.1.9";
>    src = fetchFromGitHub {
>      owner = "mastodon";
>      repo = "mastodon";
>      rev = "v4.1.9";

Since the version ends up here, do you want to either `rec` or `let` it and use `rev = "v${version}"` here as well?
