From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Sun, 12 Mar 2023 23:54:54 +0000
Message-ID: <219395.rc1133345613@nixpkgs.nixlore.dev>
In-Reply-To: <219395.patch.6db4d235b4d8@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev> <219395.patch.6db4d235b4d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395#discussion_r1133345613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
> @@ -0,0 +1,81 @@
> [...]
> +
> +    print(textwrap.dedent(
> +        '''
> +        This script will update the default.nix file with the following contents:
> +        {}\n
> +        Are you sure you want to continue [y/N]?
> +        '''
> +    ).format(nix_expr))

Please don't display any annoying prompts, it is fine to just overwrite the file since we are git version controlled.
