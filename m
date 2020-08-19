From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 19 Aug 2020 12:52:43 +0000
Message-ID: <91766.rc473004829@nixpkgs.nixlore.dev>
In-Reply-To: <91766.rc472995595@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.rc472995595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r473004829
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  preBuild = "cd projects";
> +
> +  makeFlags =
> +    stdenv.lib.optionals stdenv.isLinux  [ "PLATFORM=DEB" ] ++
> +    stdenv.lib.optionals stdenv.isDarwin [
> +      "PLATFORM=OSX"
> +      "CXX=${stdenv.cc.targetPrefix}cc" # use clang, not g++

I should clarify the comment: it makes it use clang _on darwin_, where cc=clang
