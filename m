From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk patch backports
Date: Fri, 13 May 2022 21:08:23 +0000
Message-ID: <172925.rc872839967@nixpkgs.nixlore.dev>
In-Reply-To: <172925.patch.5d15a099b94b@nixpkgs.nixlore.dev>
References: <172925@nixpkgs.nixlore.dev> <172925.patch.5d15a099b94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172925#discussion_r872839967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -77,6 +78,14 @@ stdenv.mkDerivation rec {
>      sha256 = "pXrNDkSCmBcA/fhllsdBPLYe9H915HR/2oCegjG42Ww=";
>    };
>  
> +  patchFlags = ["--binary"];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4670.patch";

```suggestion
      url = "https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4670.patch";
```
```suggestion
    # Fix GNOME Control Center crash.
    # https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/4670
    (fetchpatch {
      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/ae0166973795e750f08b89f9f0ef974d7ac48bc7.patch";
```
