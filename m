From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: allow running scripts
Date: Sun, 06 Nov 2022 14:02:40 +0000
Message-ID: <198950.rc1014835142@nixpkgs.nixlore.dev>
In-Reply-To: <198950.rc1010447210@nixpkgs.nixlore.dev>
References: <198950@nixpkgs.nixlore.dev> <198950.rc1010447210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198950#discussion_r1014835142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -141,7 +141,7 @@ in rec {
>  
>          ${workspaceDependencyLinks}
>  
> -        yarn install ${lib.escapeShellArgs (defaultYarnFlags ++ yarnFlags)}
> +        yarn install ${lib.escapeShellArgs (defaultYarnFlags ++ lib.optional "--ignore-scripts" ++ yarnFlags)}

Oh, you're right. Ommiting () only works when assigning to a var, not as function argument.
