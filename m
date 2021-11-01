From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Mon, 01 Nov 2021 09:02:35 +0000
Message-ID: <143234.rc740052230@nixpkgs.nixlore.dev>
In-Reply-To: <143234.rc738786303@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.rc738786303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r740052230
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -70,6 +70,18 @@
>  assert stdenv.isLinux;
>  
>  let
> +  # Dirty hack to make sure that `version` & `src` have

Not sure if I'm misunderstanding you, but ofborg resolves maintainers by checking which attr-paths and which files have changed and which correlate (i.e. did `<nixpkgs/pkgs/.../hello/default.nix>` and `pkgs.hello` change -> notify `pkgs.hello.meta.maintainers`, see https://github.com/NixOS/ofborg/blob/released/ofborg/src/maintainers.nix).

What I'm trying to say is, I just threw `maintainers.nix` against a local nixpkgs checkout to investigate, so I don't see how this is related to older versions as the behavior seems solely based on a single git checkout. Or am I misunderstanding you?
