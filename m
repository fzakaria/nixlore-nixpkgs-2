From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Wed, 10 Mar 2021 00:09:54 +0000
Message-ID: <104712.rc590850227@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589837988@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589837988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r590850227
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      pname = "wordlists";
> +      version = "unstable-2020-11-23";
> +
> +      dontUnpack = true;
> +
> +      propagatedBuildInputs = [ tree ];
> +
> +      symlinks = symlinkJoin {

You would need to replace `installPhase` with `postBuild`, like I've done in https://github.com/Pamplemousse/nixpkgs/pull/1
