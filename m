From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turso-cli: Install shell completions
Date: Thu, 05 Oct 2023 03:23:43 +0000
Message-ID: <259090.rc1346730787@nixpkgs.nixlore.dev>
In-Reply-To: <259090.patch.37250559790d@nixpkgs.nixlore.dev>
References: <259090@nixpkgs.nixlore.dev> <259090.patch.37250559790d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259090#discussion_r1346730787
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
> @@ -23,6 +26,13 @@ buildGo121Module rec {
>      echo "v${version}" > internal/cmd/version.txt
>    '';
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

Cross-compilation works for this package, and it can be kept working by doing this
