From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Sun, 10 Jan 2021 11:32:14 +0000
Message-ID: <107652.rc554553588@nixpkgs.nixlore.dev>
In-Reply-To: <107652.rc554459333@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.rc554459333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r554553588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    '';
> +
> +    # We run tests at the `postInstall` stage. This also installs documentation.
> +    doCheck = false;
> +
> +    postInstall = ''
> +      rm $out/bin/dmathics*
> +      SANDBOX=true python mathics/test.py --keep-going

Totally visible by the name. Maybe add a comment so that the next one does not suggest the same.
