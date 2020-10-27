From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-block: init at 2.0.1
Date: Tue, 27 Oct 2020 09:19:18 +0000
Message-ID: <101825.rc512528660@nixpkgs.nixlore.dev>
In-Reply-To: <101825.patch.ca4e00c6e3ed@nixpkgs.nixlore.dev>
References: <101825@nixpkgs.nixlore.dev> <101825.patch.ca4e00c6e3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101825#discussion_r512528660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block/default.nix b/pkgs/development/ocaml-modules/mirage-block/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [ cstruct lwt mirage-device ];
> +
> +  meta = {
> +    description = "Block signatures and implementations for MirageOS";
> +    homepage = "https://github.com/mirage/mirage-block";
> +    license = lib.licenses.isc;
> +    maintainers = [ lib.maintainers.vbgl ];
> +  };

```suggestion
  meta = with lib; {
    description = "Block signatures and implementations for MirageOS";
    homepage = "https://github.com/mirage/mirage-block";
    license = licenses.isc;
    maintainers = with maintainers; [ vbgl ];
  };
```
