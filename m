From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtreemfs: unbreak on aarch64-linux
Date: Mon, 02 Jan 2023 22:09:25 +0000
Message-ID: <208720.rc1060199288@nixpkgs.nixlore.dev>
In-Reply-To: <208720.rc1060171383@nixpkgs.nixlore.dev>
References: <208720@nixpkgs.nixlore.dev> <208720.rc1060171383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208720#discussion_r1060199288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xtreemfs/default.nix b/pkgs/tools/filesystems/xtreemfs/default.nix
> @@ -9,38 +9,57 @@
> [...]
>  , valgrind
>  , which
>  }:
>  
>  stdenv.mkDerivation {
> +  pname = "XtreemFS";
> +  # using unstable release because stable (v1.5.1) has broken repl java plugin
> +  version = "unstable-2015-06-17";

We have a couple of examples in the repository, it is not nice but effective...
