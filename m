From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klippy: 2022-03-14 -> 2022-06-18; drop python2
Date: Tue, 28 Jun 2022 15:32:29 +0000
Message-ID: <179330.rc908629867@nixpkgs.nixlore.dev>
In-Reply-To: <179330.patch.387c727f8d78@nixpkgs.nixlore.dev>
References: <179330@nixpkgs.nixlore.dev> <179330.patch.387c727f8d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179330#discussion_r908629867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -1,32 +1,38 @@
> [...]
>  
>    # we need to run this to prebuild the chelper.
> -  postBuild = "python2 ./chelper/__init__.py";
> +  postBuild = "python ./chelper/__init__.py";
> +
> +  # 2022-06-28: Python 3 is already supported in klipper, alas shebangs remained
> +  # the same - we replace them in patchPhase.
> +  patchPhase = ''

patchPhase must not be ovewritten as it breaks patches. Please use postPatch instead.

This should have been noticed in review.
