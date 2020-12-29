From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microplane: init at 0.0.25
Date: Tue, 29 Dec 2020 21:00:03 +0000
Message-ID: <107861.rc549845137@nixpkgs.nixlore.dev>
In-Reply-To: <107861.rc549565953@nixpkgs.nixlore.dev>
References: <107861@nixpkgs.nixlore.dev> <107861.rc549565953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107861#discussion_r549845137
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/microplane/default.nix b/pkgs/tools/misc/microplane/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  buildFlagsArray = ''
> +    -ldflags="-s -w -X main.version=v${version}"
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/microplane $out/bin/mp

Ok, I did another quick check, and I can't find mention of upstream calling the binary by its full name. 

And here's some new pieces of info that may help bring consensus...

Looks like the binary refers to itself as `mp`:
```
$ microplane 
Microplane makes git changes across many repos

Usage:
  mp [command]

Available Commands:
  clone       Clone all repos targeted by init
  docs        Generates markdown docs for each command
  help        Help about any command
  init        Initialize a microplane workflow
  merge       Merge pushed changes
  plan        Plan changes by running a command against cloned repos
  push        Push planned changes
  status      Status shows a workflow's progress

Flags:
  -h, --help          help for mp
  -r, --repo string   single repo to operate on

Use "mp [command] --help" for more information about a command.
```

And it looks like upstream calls the binary the shorter name in [their releases](https://github.com/Clever/microplane/releases/tag/v0.0.25):
> mp-0.0.25-darwin-amd64
> mp-0.0.25-linux-amd64
