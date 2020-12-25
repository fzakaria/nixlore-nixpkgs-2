From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-planner: init at version 1.3.74
Date: Fri, 25 Dec 2020 02:49:48 +0000
Message-ID: <107545.rc548784833@nixpkgs.nixlore.dev>
In-Reply-To: <107545.rc548755158@nixpkgs.nixlore.dev>
References: <107545@nixpkgs.nixlore.dev> <107545.rc548755158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107545#discussion_r548784833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mission-planner/default.nix b/pkgs/applications/science/robotics/mission-planner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    do
> +      mono --aot $file
> +    done
> +  '';
> +
> +  installPhase = ''
> +    # create target directoryies
> +    mkdir -p $out/{bin,opt/mission-planner}

Using ``{..,..}`` is nice if only a small part of a path changes like the last directory in a 5 deep nested path. I don't think it makes the code more readable if ``$out/`` is the only repeating part.
