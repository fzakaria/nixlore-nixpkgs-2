From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: init at 1.1.1
Date: Mon, 19 Apr 2021 15:50:18 +0000
Message-ID: <119871.rc615968171@nixpkgs.nixlore.dev>
In-Reply-To: <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
References: <119871@nixpkgs.nixlore.dev> <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119871#discussion_r615968171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/giph/default.nix b/pkgs/applications/video/giph/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/giph --prefix PATH : ${lib.makeBinPath ([ ffmpeg xdotool ] ++
> +      lib.lists.optional withNotify libnotify ++
> +      lib.lists.optional withSlop slop ++
> +      lib.lists.optional withPgrep procps
> +    )}

```suggestion
    wrapProgram $out/bin/giph \
      --prefix PATH : ${lib.makeBinPath [ ffmpeg xdotool libnotify slop procps ]}
```
