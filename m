From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 23:36:23 +0000
Message-ID: <133807.rc689004657@nixpkgs.nixlore.dev>
In-Reply-To: <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r689004657
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -48,13 +48,19 @@ rec {
> [...]
>          description = "YAML value";
>        };
> +      generate = name: value: pkgs.runCommandNoCC name {
> +        nativeBuildInputs = [ pkgs.yq ];
> +        value = builtins.toJSON value;
> +        passAsFile = [ "value" ];
> +      } ''
> +        yq --yaml-output '.' "$valuePath" > $out

The toml generator already uses remarshal so I would suggest using that instead of yq:

```suggestion
        nativeBuildInputs = [ pkgs.remarshal ];
        value = builtins.toJSON value;
        passAsFile = [ "value" ];
      } ''
        json2yaml "$valuePath" "$out"
```

I think this would be nice since remarshal and yq both have pretty big closures (although a large part of it is Python 3, which is shared between them):

```console
$ nix path-info -Sh nixpkgs.yq nixpkgs.jq nixpkgs.remarshal
/nix/store/a209ks8rkvi2hjj895w951s2q6ivzs9b-remarshal-0.14.0   	 105.7M
/nix/store/fxdf9kizs8bwvkibr3x3zyw5yvmw80ji-python3.8-yq-2.12.0	 120.7M
/nix/store/nzsa51ydpiswbff70bczkb3hp87w0sjm-jq-1.6-bin         	  33.8M
```

At some point I started working on a small Rust application that performs something similar to remarshal but has a smaller closure (and only supports json, toml, and yaml):

```console
$ nix path-info -Sh nixpkgs.kvconv
/nix/store/3l306lhsz7vv0j46kiywj8zp5kny3cpb-kvconv-0.1.0	  32.2M
```

It also runs quite a lot faster than remarshal (mainly due to the time needed to start up Python), which would help when building many configuration files. It's not complete though, but if there is interest I can put a bit of effort to get it in a publishable state.
