From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 15:30:35 +0000
Message-ID: <163568.rc824825896@nixpkgs.nixlore.dev>
In-Reply-To: <163568.rc824708266@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.rc824708266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824825896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir "$out/share"
> +    cp "${checkpoint}" "$out/share/checkpoint.pth"
> +  '';
> +
> +  # Project has no tests
> +  doCheck = false;

If you can't import the module the package is incomplete and this is an error which needs to be fixed.

> which is not always available on all platform by default

Then the package is restricted to the working platforms. Not like you could use it on the other platforms anyway. Or we just use pytorch-bin on all platforms.
