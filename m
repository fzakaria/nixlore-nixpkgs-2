From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphtage: init at 0.2.5
Date: Sat, 27 Feb 2021 10:58:51 +0000
Message-ID: <114546.rc584106041@nixpkgs.nixlore.dev>
In-Reply-To: <114546.patch.082f18c8bde9@nixpkgs.nixlore.dev>
References: <114546@nixpkgs.nixlore.dev> <114546.patch.082f18c8bde9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114546#discussion_r584106041
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphtage/default.nix b/pkgs/development/python-modules/graphtage/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    colorama
> +    intervaltree
> +    json5
> +    pyyaml
> +    scipy
> +    tqdm
> +    typing-extensions

This is really needed? `typing-extensions` is backporting features to 3.5 but upstream don't support 3.5 any more.

If not then do `substituteInPlace` to remove it from `setup.py`.
