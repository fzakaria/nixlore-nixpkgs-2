From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn: version bumps; remove patch from name
Date: Fri, 26 May 2023 08:19:18 +0000
Message-ID: <233851.rc1206407725@nixpkgs.nixlore.dev>
In-Reply-To: <233851.patch.222d966273a9@nixpkgs.nixlore.dev>
References: <233851@nixpkgs.nixlore.dev> <233851.patch.222d966273a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233851#discussion_r1206407725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -11,29 +11,23 @@
> [...]
> -  # majorMinorPatch :: String -> String
> -  majorMinorPatch = (trivial.flip trivial.pipe) [
> -    (versions.splitVersion)
> -    (lists.take 3)
> -    (strings.concatStringsSep ".")
> -  ];
> +  inherit (prev.lib) attrsets lists versions;
> +  inherit (prev.lib.strings) replaceStrings versionAtLeast versionOlder;

Aren't `versionAtLeast` and `versionOlder` from `versions` for that matter?
