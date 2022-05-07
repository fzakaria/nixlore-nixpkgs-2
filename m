From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Sat, 07 May 2022 16:47:23 +0000
Message-ID: <171418.rc867371856@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864793189@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864793189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r867371856
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -17,6 +17,7 @@
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
>  , buildPackages ? {}
>  , libcxx ? null
> +, isCompilerRT ? false

@sternenseemann yeah I think this is good too. `useLLVM` is kind of a sledge hammer when we ought to support more mix and match. I would not be opposed to specifying the *default* like we do for the linker in the platform description, but non-default compilers can do different things so we can track in the wrapper too.
