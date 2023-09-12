From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: 2022-10-06 -> 23-08-23
Date: Tue, 12 Sep 2023 04:33:07 +0000
Message-ID: <254660.rc1322349046@nixpkgs.nixlore.dev>
In-Reply-To: <254660.patch.d08d99e4f612@nixpkgs.nixlore.dev>
References: <254660@nixpkgs.nixlore.dev> <254660.patch.d08d99e4f612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254660#discussion_r1322349046
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -5,14 +5,14 @@
> [...]
>    src = fetchFromSourcehut {
>      vc = "hg";
>      owner = "~scoopta";
>      repo = "wlrobs";
> -    rev = "78be323b25e1365f5c8f9dcba6938063ca10f71f";
> -    sha256 = "sha256-/VemJkk695BdSDsODmYIPdhPwggzIhBi/0m6P+AYfx0=";
> +    rev =  "f72d5cb3cbbd";
> +    sha256 = "1nf8pg45swjwacvdaraa6l7c24i95pqds3rbradllj8jgxvk88w6";

Could you use the full revision here, `f72d5cb3cbbd3983ae6cfd86cb1940be7372681c`? It's also probably a good idea to use an SRI-formatted hash, i.e. `hash = "sha256-hiM0d38SSUqbyisP3fAtKRLBDjVKZdU2U1xyXci7yNk="`, as those are becoming the default. You can use `nix to-sri sha256:<hash>` to convert them, and if you're using an older version of Nix, applying https://github.com/NixOS/nix/commit/63c5c91cc053cbc1fcb8d3fe71c41142c9f51bfa will give you SRI hashes in the hash mismatch warning. Otherwise, looks good! I've tested this and it seems to work just fine.
