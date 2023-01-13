From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Fri, 13 Jan 2023 11:54:06 +0000
Message-ID: <210307.rc1069323693@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1069323693
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +        preStart = ''
> +          mkdir -p ~/.stash && chmod 0700 ~/.stash;
> +          rm -f ~/.stash/ffmpeg && ln -s ${cfg.ffmpegPkg}/bin/ffmpeg ~/.stash/ffmpeg;
> +          rm -f ~/.stash/ffprobe && ln -s ${cfg.ffmpegPkg}/bin/ffprobe ~/.stash/ffprobe;
> +        '';
> +
> +        script = "${cfg.package}/bin/stash";
> +        scriptArgs = "--nobrowser";

this won't quite work like that. `script` as written to a shell script file, then that file is run as an ExecStart with scriptArgs added. you'd have to use `"$@"` to get at the scriptArgs, or just go with
```suggestion
        script = ''
          exec ${cfg.package}/bin/stash --nowbrowser
        '';
```
or even
```
        serviceConfig.ExecStart = "${cfg.package}/bin/stash --nowbrowser";
```
