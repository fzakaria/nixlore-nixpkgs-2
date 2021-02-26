From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 02:46:17 +0000
Message-ID: <114297.rc583346983@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583346983
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/znapzend/default.nix b/pkgs/tools/backup/znapzend/default.nix
> @@ -21,6 +21,11 @@ let
>      propagatedBuildInputs = [ perlPackages.IOPipely Mojolicious-8-35 ];
>    };
>  
> +  perl' = perl.withPackages (p:
> +    [ Mojolicious-8-35 MojoIOLoopForkCall-0-20
> +      p.TAPParserSourceHandlerpgTAP p.IOPipely

```suggestion
    [ MojoIOLoopForkCall-0-20 p.TAPParserSourceHandlerpgTAP
```


`p.IOPipely` and `Mojolicious-8-35` are already here via `MojoIOLoopForkCall-0-20`

`perl.withPackages` magically brings all the deps which one had to explicitly put into `$PERL5LIB`.
There could be more places like that (probably all of the `$PERL5LIB`->`perl.withPackages` replacements)
