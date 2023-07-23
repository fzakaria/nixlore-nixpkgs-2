From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 14:58:14 +0000
Message-ID: <241558.rc1271465033@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271173542@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271173542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271465033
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

I just tested this different scenarios

removing the `# fix tests ` code block (including the for loop) and adding ffmpeg to nativecheckinputs doesn't work unfortunately

The failures are of type
```
 AssertionError: assert '/nix/store/f...-exit-code 42' == 'ffmpeg --std...-exit-code 42'
ffmpy> E         - ffmpeg --stdin none --stdout none --stderr multiline --exit-code 42
ffmpy> E         + /nix/store/fy4nryi6sg44iy0ipq1j46vq8v9hq5v3-ffmpeg-5.1.3-bin/bin/ffmpeg --stdin none --stdout none --stderr multiline --exit-code 42
```

strangely enough, the tests pass when removing the following code
```
    # default to store ffmpeg
    substituteInPlace ffmpy.py \
      --replace 'executable="ffmpeg",' 'executable="${ffmpeg}/bin/ffmpeg",'
```

since I'm not sure how to properly test ffmpy, I suggest to leave as is.
