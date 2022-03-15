From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Tue, 15 Mar 2022 00:48:36 +0000
Message-ID: <164176.rc826490242@nixpkgs.nixlore.dev>
In-Reply-To: <164176.rc826477560@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev> <164176.rc826477560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#discussion_r826490242
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -268,6 +268,7 @@ buildPythonPackage {
>  
>    nativeBuildInputs = lib.optional cudaSupport addOpenGLRunpath;
>  
> +  # Note that cudatoolkit is necessary since jaxlib looks for "ptxas" in $PATH.

Correct, it's a little messy due to the way jaxlib's upstream build system is set up.
