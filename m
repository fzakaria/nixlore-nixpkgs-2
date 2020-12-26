From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Sat, 26 Dec 2020 18:56:28 +0000
Message-ID: <107545.rc549020363@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548888268@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548888268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r549020363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    for file in $AOT_FILES
> +    do
> +      mono --aot $file
> +    done
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,opt/mission-planner}

He is talking about hooks like https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/build-support/ocaml/oasis.nix#L24. Some other hooks add things to those phases which could be skipped.
