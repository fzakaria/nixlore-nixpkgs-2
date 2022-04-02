From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 02 Apr 2022 18:08:28 +0000
Message-ID: <160246.rc841103512@nixpkgs.nixlore.dev>
In-Reply-To: <160246.rc837448647@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.rc837448647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r841103512
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, fetchurl }:
> +
> +let
> +  srcs = {
> +    x86_64-linux = fetchurl {
> +      url = "https://videomap.it/script/dms-ubuntu-x64";

> ![image](https://user-images.githubusercontent.com/29521461/161394971-037c7ab5-d8c0-4711-b9d0-fe5b1e5b030f.png)

This is normal. Click on the `Save this url in the Wayback Machine` and it should generate and archive a new snapshot.

As long as the site doesn't have e.g. a `robots.txt` disallowing Wayback Machine crawler, this should work. If this still doesn't work, let's find another solution.

> A solution the guys from AUR used were to store those binaries in a cloud storage provider, but I dont think this should be our solution.

Instead of `url`, you can also use `urls` that accept a list of URLs. As long as at least one of those URLs matches the `sha256`, the build will work.

So we can keep the current URL, add as a fallback the binaries from AUR and https://archive.org link.
