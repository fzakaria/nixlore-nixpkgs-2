From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20200922 -> 20210122
Date: Mon, 01 Feb 2021 02:04:01 +0000
Message-ID: <111499.rc567526686@nixpkgs.nixlore.dev>
In-Reply-To: <111499.rc567524316@nixpkgs.nixlore.dev>
References: <111499@nixpkgs.nixlore.dev> <111499.rc567524316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111499#discussion_r567526686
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

We may need `coreutils` still in the path to find things, but I believe the patch itself is not needed.
