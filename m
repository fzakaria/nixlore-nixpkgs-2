From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Thu, 06 May 2021 01:07:39 +0000
Message-ID: <114419.rc627012207@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615489172@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615489172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r627012207
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
> @@ -0,0 +1,187 @@
> [...]
> +  pname = getName package;
> +  command = "${package}/bin/${pname}";
> +  getDefaultConfig = file: builtins.fromJSON (builtins.readFile
> +    (pkgs.runCommand file { } ''
> +      file=$(find ${package.src} -name '${file}' | head -1)
> +      ${pkgs.yq}/bin/yq . $file > $out
> +    '')
> +  );

just fixed this in the formats file
