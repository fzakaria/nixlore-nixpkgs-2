From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 22 Nov 2021 22:02:01 +0000
Message-ID: <147036.rc754667810@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.e54be9a1383a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r754667810
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-eIr6AxBgX/cArO9qEYG5jnSiaDIddYiDbAYNqjcnrNc=";
> +  };
> +
> +  patches = [
> +     # Relax requirements from "==" to ">="

if all the `==` are being replaced to `>=` then this can be done
```
  postPatch = ''
    substituteInPlace requirements.txt \
      --replace "==" ">="
  '';
```
