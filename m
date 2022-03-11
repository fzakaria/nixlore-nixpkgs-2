From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 13:42:42 +0000
Message-ID: <163568.rc824723085@nixpkgs.nixlore.dev>
In-Reply-To: <163568.rc824708266@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.rc824708266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824723085
X-GitHub-Login: azuwis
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

It's a bit tricky, `torchlibrosa` `piano-transcription-inference` `pianotrans` all depend on `pytorch`, which is not always available on all platform by default, simply use pythonImportsCheck to test will give error: `ModuleNotFoundError: No module named 'torch'`

My solution to make the final `pianotrans` command work is to choose `pytorch` or `pytorch-bin` based on host platforms, but I don't think it's good idea to put this logic to the package definitions.
