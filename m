From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Tue, 15 Mar 2022 00:37:10 +0000
Message-ID: <164176.rc826486027@nixpkgs.nixlore.dev>
In-Reply-To: <164176.rc826477560@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev> <164176.rc826477560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#discussion_r826486027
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

I don't think this would be an easy patch to say the least. The problematic code is part of tensorflow and there's lots of places where ptxas is referenced: https://cs.github.com/?q=repo%3Atensorflow%2Ftensorflow+ptxas&p=1&pt=9f8f0af67fa730b51fa54e5d174510575e3126bad9e80d749afa326127e0e59f64151e1aa0e68172d5fa8c55c5c439ccd4bcf6456e957391b0d801618432f20a234e2642a839e083eac00d697a2cc15d198841aa3969a1f10e5d7db932ad76e9ea0d17f78b9738f1&scope=&scopeName=All+repos
