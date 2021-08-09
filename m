From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1password: Install polkit action file
Date: Mon, 09 Aug 2021 18:17:17 +0000
Message-ID: <132478.rc685418582@nixpkgs.nixlore.dev>
In-Reply-To: <132478.patch.1fa5b5d2b2ee@nixpkgs.nixlore.dev>
References: <132478@nixpkgs.nixlore.dev> <132478.patch.1fa5b5d2b2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132478#discussion_r685418582
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -86,6 +86,10 @@ stdenv.mkDerivation rec {
>        substituteInPlace $out/share/applications/${pname}.desktop \
>          --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
>  
> +      # Polkit file
> +      mkdir -p $out/share/polkit-1/actions
> +      cp -a com.1password.1Password.policy $out/share/polkit-1/actions/

This  can be done in a single step using something like:

```suggestion
      install -Dm 0644 -t $out/share/polkit-1/actions com.1password.1Password.policy
```
