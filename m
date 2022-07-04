From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Mon, 04 Jul 2022 17:41:50 +0000
Message-ID: <160978.rc913168419@nixpkgs.nixlore.dev>
In-Reply-To: <160978.patch.7f6e289097ac@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev> <160978.patch.7f6e289097ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#discussion_r913168419
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/generate.scala b/pkgs/applications/editors/vscode/extensions/generate.scala
> @@ -0,0 +1,185 @@
> [...]
> +      |  meta.license = ${knownLicenses
> +        .map(l => s"lib.licenses.$l")
> +        .mkString("[ ", " ", " ]")};""".stripMargin
> +    case other =>
> +      // side effect
> +      println(
> +        s"${Console.YELLOW}Unknown license for $publisher.$name: $other${Console.RESET}. Add it in overrides.nix."
> +      )

As the extension's manifest includes a description and the homepage of the extension it might be sensible to set `meta.homepage` and `meta.description` as well.
