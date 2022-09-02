From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 17:51:44 +0000
Message-ID: <189397.rc961897569@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961870696@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961870696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961897569
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -28,22 +28,29 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    mesonFlags = [
>      "-Dpygi-overrides-dir=${placeholder "out"}/${python.sitePackages}/gi/overrides"
> +    # This is only used for figuring out what version of Python is in
> +    # use, and related stuff like figuring out what the install prefix
> +    # should be, but it does need to be able to execute Python code.
> +    "-Dpython=${python.pythonForBuild.interpreter}"

changed the comment
