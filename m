From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Fri, 23 Apr 2021 03:15:07 +0000
Message-ID: <99968.rc618910318@nixpkgs.nixlore.dev>
In-Reply-To: <99968.rc611047412@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.rc611047412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r618910318
X-GitHub-Login: jonringer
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

done. Thanks
