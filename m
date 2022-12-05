From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.0.6.2 -> 0.0.8
Date: Mon, 05 Dec 2022 21:03:50 +0000
Message-ID: <203979.rc1040093445@nixpkgs.nixlore.dev>
In-Reply-To: <203979.patch.ebbe399267dd@nixpkgs.nixlore.dev>
References: <203979@nixpkgs.nixlore.dev> <203979.patch.ebbe399267dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203979#discussion_r1040093445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -47,16 +47,18 @@ stdenv.mkDerivation rec {
> [...]
> +      ];
> +    in
> +    ''
> +      # Add missing libraries to appflowy using the ones it comes with
> +      makeWrapper $out/opt/app_flowy $out/bin/appflowy \
> +            --set LD_LIBRARY_PATH "$out/opt/lib/" \
> +            --prefix PATH : "${binPath}"
> +    '';

```suggestion
  preFixup = ''
    # Add missing libraries to appflowy using the ones it comes with
    makeWrapper $out/opt/app_flowy $out/bin/appflowy \
      --set LD_LIBRARY_PATH "$out/opt/lib/" \
      --prefix PATH : "${lib.makeBinPath [ xdg-user-dirs ]}"
  '';
```
