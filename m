From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] backport of graalvm{8,11}-ce, babashka clj kondo
Date: Fri, 13 Nov 2020 18:52:40 +0000
Message-ID: <103598.rc523159436@nixpkgs.nixlore.dev>
In-Reply-To: <103598.patch.9e757784df72@nixpkgs.nixlore.dev>
References: <103598@nixpkgs.nixlore.dev> <103598.patch.9e757784df72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103598#discussion_r523159436
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>      '';

(Commenting here since it's closest to the relevant position): Don't you want to remove the "broken" flag as well? Its possible that it is only marked broken on the stable channel, so the backport probably doesn't include that part. In that case you should keep the cherry-picks intact and add a new commit that removes the `meta.broken` attributes.
