From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 22 Jul 2023 00:01:33 +0000
Message-ID: <241558.rc1271173630@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.9560f94ef2d8@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.9560f94ef2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271173630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-kuLhmCG80BmXdqpW67UanBnuYiL2Oh1jKt7IgmVNEAM=";
> +  };
> +
> +  postPatch = ''
> +    # default to store ffmpeg
> +    substituteInPlace ffmpy.py \
> +      --replace 'executable="ffmpeg",' 'executable="${ffmpeg}/bin/ffmpeg",'

```suggestion
      --replace 'executable="ffmpeg",' 'executable="${ffmpeg-headless}/bin/ffmpeg",'
```

Please check whether the headless variant of ffmpeg is suitable. I would imagine it could be.
