From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Wed, 27 Jan 2021 21:41:48 +0000
Message-ID: <110962.rc565654094@nixpkgs.nixlore.dev>
In-Reply-To: <110962.patch.6a444722f916@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.patch.6a444722f916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r565654094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mv nb $out/bin/
> +    mv bin/bookmark $out/bin/
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion etc/nb-completion.{bash,zsh}

That is not run because you have overwritten installPhase without running pre and postInstall.
