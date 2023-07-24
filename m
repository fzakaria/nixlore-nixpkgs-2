From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 01:01:14 +0000
Message-ID: <241558.rc1271618087@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271173542@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271173542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271618087
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # default to store ffmpeg
> +    substituteInPlace ffmpy.py \
> +      --replace 'executable="ffmpeg",' 'executable="${ffmpeg}/bin/ffmpeg",'
> +
> +    # fix tests assuming "ffmpeg"
> +    for fname in tests/*.py; do
> +      echo 'FFmpeg.__init__.__defaults__ = ("ffmpeg", *FFmpeg.__init__.__defaults__[1:])' >>"$fname"
> +    done

I added that exact comment to clarify the situation.
