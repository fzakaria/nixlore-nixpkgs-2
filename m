From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: init at 2021-03-12
Date: Thu, 08 Apr 2021 12:52:25 +0000
Message-ID: <118807.rc609665208@nixpkgs.nixlore.dev>
In-Reply-To: <118807.rc609662895@nixpkgs.nixlore.dev>
References: <118807@nixpkgs.nixlore.dev> <118807.rc609662895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118807#discussion_r609665208
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/foxotron/default.nix b/pkgs/applications/graphics/foxotron/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/foxotron}
> +    cp -R Foxotron ../{config.json,Shaders,Skyboxes} $out/lib/foxotron/
> +    wrapProgram $out/lib/foxotron/Foxotron \
> +      --run "cd $out/lib/foxotron"
> +    ln -s $out/{lib/foxotron,bin}/Foxotron

That's not a rule though, and it's for upstream to decide what they call their binaries.
