From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Sat, 26 Dec 2020 00:22:48 +0000
Message-ID: <107545.rc548925396@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548888268@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548888268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548925396
X-GitHub-Login: wucke13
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

What would you like to see here? Shall I move my custom phases to become `pre` phases? Other than that, I can't see how any of changes in the docs could be used for this? And even that is only possible for the `buildPhase`, not for `installPhase`. Otherwise we get `make: *** No rule to make target 'install'.  Stop.`. I"m really looking forward to improving here, because you brought something important - but I need your help for doing so.
