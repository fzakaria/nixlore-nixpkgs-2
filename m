From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 20:41:29 +0000
Message-ID: <217229.rc1112305177@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112135011@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112135011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112305177
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    }
> +    {
> +      url = "https://github.com/ziglibs/known-folders";
> +      rev = "24845b0103e611c108d6bc334231c464e699742c";
> +      sha256 = "sha256-xMgdOKwWqBmw7avcioqQQrrPU1MjzlBMtNjqPfOEtDQ=";
> +    }
> +    {
> +      url = "https://github.com/yaml/libyaml";

These are bound to a [lock file](https://github.com/nektro/zigmod/blob/b47ad60a009653139dc811ce5c66f9b8f53cd34b/zigmod.lock) and hard coded in the [build program](https://github.com/nektro/zigmod/blob/b47ad60a009653139dc811ce5c66f9b8f53cd34b/deps.zig#L51-L69).

Do you suggest adding all of them to Nixpkgs and using an override with a specific commit for each of them?
