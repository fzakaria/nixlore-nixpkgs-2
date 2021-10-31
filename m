From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Sun, 31 Oct 2021 22:55:38 +0000
Message-ID: <143234.rc739888215@nixpkgs.nixlore.dev>
In-Reply-To: <143234.rc738786303@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.rc738786303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r739888215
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

OK, this doesn't seem to work with ofborg's way of detecting a position. cc @cole-h is this intended to be working? Otherwise I'd consider to just merge it now to fix the underlying issue for now :)
