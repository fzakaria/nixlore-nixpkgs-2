From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.28.1 -> 0.29.0
Date: Wed, 12 Jul 2023 12:00:05 +0000
Message-ID: <242896.rc1261073300@nixpkgs.nixlore.dev>
In-Reply-To: <242896.rc1260356240@nixpkgs.nixlore.dev>
References: <242896@nixpkgs.nixlore.dev> <242896.rc1260356240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242896#discussion_r1261073300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -29,16 +29,21 @@
> [...]
>    };
> -  vendorHash = "sha256-vq19exqsEtXhN20mgC5GCpYGm8s9AC6nlfCfG1lUiI8=";
> +
> +  goModules = (buildGoModule {
> +    pname = "kitty-go-modules";
> +    inherit src version;
> +    vendorHash = "sha256-jk2EcYVuhV/UQfHAIfpnn8ZIZnwjA/o8YRXmpoC85Vc=";
> +  }).go-modules;

Yeah, basically. Now that I know why it was done, it makes sense but if the comment would be more close to this but those are details. Lets merge this now.
