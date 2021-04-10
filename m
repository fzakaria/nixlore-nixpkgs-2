From: "strikerlulu" <strikerlulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Sat, 10 Apr 2021 13:48:07 +0000
Message-ID: <99968.rc611047412@nixpkgs.nixlore.dev>
In-Reply-To: <99968.patch.060d02570254@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.patch.060d02570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r611047412
X-GitHub-Login: strikerlulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -94,4 +96,58 @@ in
> [...]
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/applications
> +      for item in ${unwrapped}/share/applications/*.desktop; do
> +        ln -s $item $out/share/applications/
> +      done
> +    '';
> +
> +    runScript = "${unwrapped}/bin/code";

what about vscodium ? its `bin/codium`
