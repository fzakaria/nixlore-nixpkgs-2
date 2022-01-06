From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-metadata: init at 1.5.0
Date: Thu, 06 Jan 2022 23:36:26 +0000
Message-ID: <153767.rc779936054@nixpkgs.nixlore.dev>
In-Reply-To: <153767.rc779927294@nixpkgs.nixlore.dev>
References: <153767@nixpkgs.nixlore.dev> <153767.rc779927294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153767#discussion_r779936054
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-metadata/default.nix b/pkgs/development/python-modules/tensorflow-metadata/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  patches = [
> +    ./build.patch
> +  ];
> +
> +  # Default build pulls in Bazel + extra deps, given the actual build
> +  # is literally three lines (see below) - replace it with custom build.
> +  preBuild = ''
> +    set -e

Apparently yes (adding failing command aborts the build indeed even without this setting), thanks for noticing! Removed. Was confused by seeing it regularly in other derivations - looks like this is not a common knowledge?
