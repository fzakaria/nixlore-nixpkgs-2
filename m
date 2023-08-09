From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Wed, 09 Aug 2023 23:00:31 +0000
Message-ID: <248207.rc1289337574@nixpkgs.nixlore.dev>
In-Reply-To: <248207.patch.2baf2502ea9f@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev> <248207.patch.2baf2502ea9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#discussion_r1289337574
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -1,10 +1,12 @@
> [...]
> +, lib
>  , babashka-unwrapped
>  , clojure
>  , makeWrapper
>  , rlwrap
>  
>  , jdkBabashka ? clojure.jdk
> +, enableRlwrap ? false

Enable looks like it is something that babashka itself offers. I think `withRlwrap` would fit better here.
