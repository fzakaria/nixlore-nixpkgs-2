From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Tue, 05 Jul 2022 01:21:13 +0000
Message-ID: <160978.rc913317819@nixpkgs.nixlore.dev>
In-Reply-To: <160978.rc913168419@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev> <160978.rc913168419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#discussion_r913317819
X-GitHub-Login: kubukoz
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

It'll take a little work to render in a pretty way but I think it's worth doing. We can probably add a lot more in future PRs too.
