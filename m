From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: add jq and systemd to PATH of makoctl
Date: Thu, 02 Mar 2023 22:08:50 +0000
Message-ID: <217830.rc1123778781@nixpkgs.nixlore.dev>
In-Reply-To: <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
References: <217830@nixpkgs.nixlore.dev> <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217830#discussion_r1123778781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
> @@ -22,6 +22,17 @@ stdenv.mkDerivation rec {
> [...]
> +      # make sure busctl and jq are available
> +      runtimePath = lib.makeBinPath [ systemd jq ];
> +    in
> +    ''
> +      gappsWrapperArgs+=(
> +        --prefix PATH : "${runtimePath}"
> +      )
> +    '';

```suggestion
  preFixup = ''
    # make sure busctl and jq are available
    gappsWrapperArgs+=(
      --prefix PATH : "${lib.makeBinPath [ systemd jq ]}"
    )
  '';
```
