From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.7.20
Date: Fri, 26 Feb 2021 19:43:07 +0000
Message-ID: <114402.rc583876268@nixpkgs.nixlore.dev>
In-Reply-To: <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev> <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402#discussion_r583876268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urfave-cli-completion/default.nix b/pkgs/development/libraries/urfave-cli-completion/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +            "$out/share/zsh/site-functions/_$NAME"
> +    '';
> +  in
> +  ''
> +    runHook preInstallCheck
> +    mkdir -p $out/share/urfave-cli-complete
> +    ln -s ${urfave-cli-completion_2}/share/urfave-cli-complete/v2 $out/share/urfave-cli-complete
> +    ln -s ${urfave-cli-completion_1}/share/urfave-cli-complete/v1 $out/share/urfave-cli-complete

Isn't this overwriting the link?
