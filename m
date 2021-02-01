From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20200922 -> 20210122
Date: Mon, 01 Feb 2021 18:17:04 +0000
Message-ID: <111499.rc568038286@nixpkgs.nixlore.dev>
In-Reply-To: <111499.rc567524316@nixpkgs.nixlore.dev>
References: <111499@nixpkgs.nixlore.dev> <111499.rc567524316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111499#discussion_r568038286
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -1,21 +1,14 @@
> [...]
>    };
>  
> -  patches = [
> -    ./fix-max-line-length-allowed.diff
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace src/parallel --subst-var-by coreutils ${coreutils}

propagatedBuildInputs should help. It places runtime-references into a `nix-support` subdirectory so that they are detected by the hash checker.

https://github.com/tomberek/nixpkgs/blob/621bb74bd8b8a8bc0546b4ebdae62db067802104/pkgs/tools/admin/bash-my-aws/default.nix#L26
https://nixos.org/guides/nix-pills/basic-dependencies-and-hooks.html#idm140737319491072
