From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Tue, 04 Apr 2023 15:16:58 +0000
Message-ID: <224480.rc1157412944@nixpkgs.nixlore.dev>
In-Reply-To: <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1157412944
X-GitHub-Login: Gabriella439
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

Are all of these `path` entries necessary?  I believe the `create-builder` script already pins what it needs.
