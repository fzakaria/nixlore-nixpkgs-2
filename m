From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Fri, 25 Dec 2020 02:48:08 +0000
Message-ID: <107545.rc548784584@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548755085@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548755085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548784584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    for file in $AOT_FILES
> +    do
> +      mono --aot $file
> +    done
> +  '';
> +
> +  installPhase = ''
> +    # create target directoryies

Comments for complex intuitive parts of code are good. On the other hand comments for easy to overlook and understand code are not that useful and easily get out of date. Creating directories with ``mkdir -p`` is a very common thing in nix and does not require a comment.
