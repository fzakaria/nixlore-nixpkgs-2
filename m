From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Sun, 04 Apr 2021 15:30:05 +0000
Message-ID: <116074.rc606817119@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc605844735@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc605844735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r606817119
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,1079 @@
> [...]
> +
> +  discourse-rake = pkgs.runCommandNoCC "discourse-rake" {
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
> +  } ''
> +    mkdir -p $out/bin
> +    makeWrapper ${cfg.package.rubyEnv}/bin/rake $out/bin/discourse-rake \
> +        ${lib.concatStrings (lib.mapAttrsToList (name: value: "--set ${name} '${value}' ") discourseEnv)} \
> +        --prefix PATH : ${lib.makeBinPath discourseDeps} \

It's not really dependent on any runtime configuration, not anymore (and rake shouldn't need access to the `UNICORN_`-variables), so I moved `discourse-rake` into the package instead. Note that it uses `rake` from the `rubyEnv`, though, so it's not possible to do in the `fixupPhase`.
