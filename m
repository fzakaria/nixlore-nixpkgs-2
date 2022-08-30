From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Tue, 30 Aug 2022 19:16:34 +0000
Message-ID: <188354.rc958844476@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc957656189@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc957656189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r958844476
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,34 @@
>        dir + "/${name}"
>    ) (builtins.readDir dir));
>  
> +  # findBySuffix: String -> Path -> [ Path ]
> +  #
> +  # Given a suffix and directory, return a filtered list containing the full
> +  # path to all files matching the given suffix recursively.
> +  #

It feels weird to me to include a note about IFD only for this specific function, but not for others like `cleanSource`, etc. There's nothing special about `findByPrefix` or `find` that makes it more prone to IFD.
