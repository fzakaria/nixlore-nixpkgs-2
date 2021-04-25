From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Sun, 25 Apr 2021 16:22:28 +0000
Message-ID: <99968.rc619840419@nixpkgs.nixlore.dev>
In-Reply-To: <99968.patch.060d02570254@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.patch.060d02570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r619840419
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -97,4 +99,64 @@ in
> [...]
> +
> +    passthru = {
> +      inherit executableName;
> +      inherit (unwrapped) pname version; # for home-manager module
> +    };
> +
> +    meta = meta // {
> +      description = ''

I think it would be better if this description didn't replace the original, but extended it by this paragraph. Also, the descriptions of the unwrapped packages should mention that this FHS wrapped package exist, and hint at the typical kinds of bugs in which one would want to opt for it.
