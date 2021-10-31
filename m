From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Sun, 31 Oct 2021 23:36:01 +0000
Message-ID: <143234.rc739892715@nixpkgs.nixlore.dev>
In-Reply-To: <143234.rc738786303@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.rc738786303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r739892715
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -70,6 +70,18 @@
>  assert stdenv.isLinux;
>  
>  let
> +  # Dirty hack to make sure that `version` & `src` have

Some ofborg behaviors rely on the old version to be set up correctly. Could that be the case with this?
