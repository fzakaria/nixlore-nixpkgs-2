From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: add wrapper
Date: Tue, 11 Jul 2023 16:30:21 +0000
Message-ID: <240639.rc1259984989@nixpkgs.nixlore.dev>
In-Reply-To: <240639.rc1255223094@nixpkgs.nixlore.dev>
References: <240639@nixpkgs.nixlore.dev> <240639.rc1255223094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240639#discussion_r1259984989
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/wrapper.nix b/pkgs/tools/admin/lxd/wrapper.nix
> @@ -0,0 +1,60 @@
> [...]
> +  name = "lxd-${lxd-unwrapped.version}";
> +
> +  paths = [ lxd-unwrapped ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/lxd --prefix PATH : ${binPath}

Added.
