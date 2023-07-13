From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Thu, 13 Jul 2023 12:17:20 +0000
Message-ID: <241558.rc1262474923@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.9560f94ef2d8@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.9560f94ef2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1262474923
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    ffmpeg
> +  ];
> +
> +  pythonImportsCheck = [ "ffmpy" ];
> +

```suggestion

  doCheck = false; # no tests in sdist, no tags on github

```

Disable the tests, if there are none. The situation is somewhat common, so we can probably skip the bigger comment above src.
