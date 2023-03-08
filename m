From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 21:22:41 +0000
Message-ID: <217532.rc1130036713@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129327396@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129327396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1130036713
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sox/default.nix b/pkgs/development/python-modules/sox/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

I am working on this but I got a lot of tests looking for files in `/build/sox-1.4.1/tests/data` but are not found.
Test code is using `os.path.dirname(__file__)` which I assume returns `/build/sox-1.4.1/tests` which seems to not be the correct value.

Since I am not a python dev *and* new to nix packaging, I have no idea on how to fix that.

Any help is welcome.
