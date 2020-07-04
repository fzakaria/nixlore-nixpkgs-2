From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-music-scripts: fix build
Date: Sat, 04 Jul 2020 18:48:43 +0000
Message-ID: <92275.rc449796481@nixpkgs.nixlore.dev>
In-Reply-To: <92275.rc449791274@nixpkgs.nixlore.dev>
References: <92275@nixpkgs.nixlore.dev> <92275.rc449791274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92275#discussion_r449796481
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/google-music-scripts/default.nix b/pkgs/tools/audio/google-music-scripts/default.nix
> @@ -1,19 +1,36 @@
>  { lib, python3 }:
>  
> -with python3.pkgs;
> +let
> +  py = python3.override {

since this is an application, and the main concern is just that we can do `google-music-scripts ... `, I don't think it's too much of a concern.

In general though, I agree, it would be nice if this was more composable
