From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Thu, 01 Apr 2021 17:57:00 +0000
Message-ID: <116074.rc605844735@nixpkgs.nixlore.dev>
In-Reply-To: <116074.patch.642854055c43@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.patch.642854055c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r605844735
X-GitHub-Login: picnoir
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

~Is there a particular thing preventing us from wrapping the binary with these dependencies directly in the discourse package fixupPhase?~

Right, we need to inject `discourseEnv`, it can't happen in the package description :thinking: 

I don't really like seeing some dependency injection happening here, but I don't see any other way to do that.
