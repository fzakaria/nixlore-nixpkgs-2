From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Thu, 03 Aug 2023 10:47:53 +0000
Message-ID: <246923.rc1283021677@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1283021677
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +36,39 @@ in {
> [...]
>        # TODO(@sternenseemman): fix symlinked directories not getting indexed,
>        # see: https://inbox.vuxu.org/mandoc-tech/20210906171231.GF83680@athene.usta.de/T/#e85f773c1781e3fef85562b2794f9cad7b2909a3c
>        extraSetup = lib.mkIf config.documentation.man.generateCaches ''
> -        ${makewhatis} -T utf8 ${
> +        for man_path in ${
>            lib.concatMapStringsSep " " (path:
>              "$out/" + lib.escapeShellArg path
>            ) cfg.manPath

```suggestion
          lib.escapeShellArgs (map (path: "$out/${path}") cfg.manPath)
```
