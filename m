From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Mon, 17 May 2021 10:24:46 +0000
Message-ID: <122287.rc633413123@nixpkgs.nixlore.dev>
In-Reply-To: <122287.rc633407742@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev> <122287.rc633407742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#discussion_r633413123
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -2,10 +2,10 @@
>  { fetchgit, applyPatches }: let
>    src = fetchgit {
>      url = "https://github.com/tootsuite/mastodon.git";
> -    rev = "v3.3.0";
> -    sha256 = "17wvggvy5mmyf3f1i5v1hgvh6wjdhg9hb3wiyfaydx0slsg03qba";
> +    rev = "v3.4.0";

Currently the updateScript has an `--url` flag, which takes an arbitrary git url, e.g. for a custom fork of Mastodon. I'd rather keep that functionality than narrowing it down to GitHub only repos. Also distinguihsing from the URL wether to use `fetchFromGithub` or `fetchgit` sounds tedious.

So I'd vouch for keeping it that way.
