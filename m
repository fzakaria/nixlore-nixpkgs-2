From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandorgue: 0.3.1-r2333 -> 3.8.0-1, add darwin support
Date: Sat, 15 Oct 2022 14:10:08 +0000
Message-ID: <195134.rc996311431@nixpkgs.nixlore.dev>
In-Reply-To: <195134.patch.0057a04a77e4@nixpkgs.nixlore.dev>
References: <195134@nixpkgs.nixlore.dev> <195134.patch.0057a04a77e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195134#discussion_r996311431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/grandorgue/default.nix b/pkgs/applications/audio/grandorgue/default.nix
> @@ -1,32 +1,56 @@
> [...]
> +
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/{Applications,bin,lib}
> +    mv $out/GrandOrgue.app $out/Applications/
> +    for lib in $out/Applications/GrandOrgue.app/Contents/MacOS/lib*; do
> +      ln -s $lib $out/lib/
> +    done
> +    makeWrapper $out/{Applications/GrandOrgue.app/Contents/MacOS,bin}/GrandOrgue

```suggestion
    ln -s $out/Applications/GrandOrgue.app/Contents/MacOS/GrandOrgue $out/bin/GrandOrgue
```
