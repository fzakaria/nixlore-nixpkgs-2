From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: fix script dependencies on bash and dialog
Date: Fri, 04 Nov 2022 23:37:31 +0000
Message-ID: <199581.rc1014524013@nixpkgs.nixlore.dev>
In-Reply-To: <199581.patch.8dc7d564aa91@nixpkgs.nixlore.dev>
References: <199581@nixpkgs.nixlore.dev> <199581.patch.8dc7d564aa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199581#discussion_r1014524013
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gammu/default.nix b/pkgs/applications/misc/gammu/default.nix
> @@ -17,7 +17,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = [ ./bashcomp-dir.patch ./systemd.patch ];
> +  patches = [ ./bashcomp-dir.patch ./systemd.patch ./gammu-config-dialog.patch ];
> +  postPatch = ''
> +    substituteInPlace utils/jadmaker --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace utils/gammu-config --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace utils/gammu-config --replace "NIX_PUT_DIALOG_PATH_HERE" "${dialog}/bin/dialog"

We can use `substituteAll` on the patch itself. Maybe this is cleaner? For example:

```nix
{
  patches = [
    ./bashcomp-dir.patch
    ./systemd.patch
    (substituteAll {
      src = ./gammu-config-dialog.patch;
      dialog-path = "${dialog}/bin/dialog";
    })
  ];
}
```

where the patch would contain a line like `DIALOG=@dialog-path@`.
