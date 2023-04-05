From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Wed, 05 Apr 2023 15:34:13 +0000
Message-ID: <224480.rc1158688832@nixpkgs.nixlore.dev>
In-Reply-To: <224480.rc1157412944@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.rc1157412944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1158688832
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +              system = linuxSystem;
> +              maxJobs = 4;
> +              supportedFeatures = [ "kvm" "benchmark" "bigparallel" ];
> +            }];
> +
> +            launchd.daemons.darwin-builder = {
> +              command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
> +              path = [ "/usr/bin" pkgs.coreutils pkgs.nix ];

Indeed, you are correct. I just had to qualify the use of nix-shell in the `create-builder` script and then it worked. I have deleted this line now.
