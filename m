From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Fri, 25 Dec 2020 16:05:25 +0000
Message-ID: <107545.rc548888268@nixpkgs.nixlore.dev>
In-Reply-To: <107545.patch.54c2534c3bd7@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.patch.54c2534c3bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548888268
X-GitHub-Login: doronbehar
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

Missing hooks here and also for the buildPhase. Read https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md .
