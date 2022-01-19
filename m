From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Wed, 19 Jan 2022 17:52:22 +0000
Message-ID: <152957.rc788001733@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc787040449@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc787040449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r788001733
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  cmakeFlags = [
> +    "-Bcmake_build"
> +    "-Sopensfm/src"
> +  ];
> +  patches = [
> +    ./fix-cmake.patch
> +    ./fix-scripts.patch
> +    ./fix-report-generation.patch

You're right, I should get `fix-report-generation.patch` merged upstream before this PR can get a go (I've opened a quick [PR](https://github.com/mapillary/OpenSfM/pull/854)), but the other two
- make distribution-related adjustments (like fixing shebangs and pointing cmake at different places)
- are probably bit harder to get approved upstream
