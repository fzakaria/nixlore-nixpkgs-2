From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add update script, and 1.5.3 -> 1.5.4
Date: Wed, 17 Mar 2021 15:13:04 +0000
Message-ID: <116466.rc596111957@nixpkgs.nixlore.dev>
In-Reply-To: <116466.patch.cc21bf78371c@nixpkgs.nixlore.dev>
References: <116466@nixpkgs.nixlore.dev> <116466.patch.cc21bf78371c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116466#discussion_r596111957
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/update-1.5.py b/pkgs/development/compilers/julia/update-1.5.py
> @@ -0,0 +1,22 @@
> [...]
> +import requests
> +import subprocess
> +
> +latest = requests.get("https://api.github.com/repos/JuliaLang/julia/releases/latest").json()["tag_name"]
> +assert latest[0] == "v"
> +major, minor, patch = latest[1:].split(".")
> +assert major == "1"
> +# When a new minor version comes out we'll have to refactor/copy this update script.

What do you mean by this?  I see "1.5.nix" hard-coded below, but otherwise things should work, no?
