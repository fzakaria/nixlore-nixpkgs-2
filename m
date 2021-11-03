From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: Install git credential helper without an option
Date: Wed, 03 Nov 2021 12:46:05 +0000
Message-ID: <144408.rc741900596@nixpkgs.nixlore.dev>
In-Reply-To: <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
References: <144408@nixpkgs.nixlore.dev> <144408.patch.4d6c9e246c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144408#discussion_r741900596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -61,7 +58,7 @@ rustPlatform.buildRustPackage rec {
>      patchShebangs bin/pass-import
>      substituteInPlace bin/pass-import \
>          --replace pass ${pass}/bin/pass
> -  '' + lib.optionalString withGitCredential ''
> +  '' + ''
>      patchShebangs bin/git-credential-rbw
>      substituteInPlace bin/git-credential-rbw \
>          --replace rbw $out/bin/rbw

Lets move that to the beginning before any conditional stuff.
