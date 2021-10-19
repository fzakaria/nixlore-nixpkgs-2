From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: 0.5.8.4 -> 0.5.9.1
Date: Tue, 19 Oct 2021 00:29:28 +0000
Message-ID: <141904.rc731405936@nixpkgs.nixlore.dev>
In-Reply-To: <141904.patch.53e7de919ddc@nixpkgs.nixlore.dev>
References: <141904@nixpkgs.nixlore.dev> <141904.patch.53e7de919ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141904#discussion_r731405936
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -111,6 +118,19 @@ buildPythonApplication rec {
> [...]
> +  preCheck = "export HOME=$PWD";
> +  checkPhase = ''
> +    runHook preCheck
> +    xvfb-run -s '-screen 0 800x600x24' make test
> +    runHook postCheck
> +  '';
> +
> +  # unhardcodes xrandr and fixes nosetests

Link the upstream pr
