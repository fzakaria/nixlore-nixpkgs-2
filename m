From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Tue, 13 Apr 2021 00:10:55 +0000
Message-ID: <118685.rc612031635@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r612031635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MaterializeInc";
> +    repo = pname;
> +    inherit rev;
> +    hash = "sha256-8nonB/KRv4qOGvJhh0v3UwlBzAXfzb3afeCm/7/E0AU=";
> +  };
> +
> +  cargoSha256 = "sha256-6bObwtUGTLG8oCNzRnW31gFhb4yBwqDkoijkivPY1z0=";

```suggestion
  cargoSha256 = "sha256-5slgICqLZFqxPymgHvq98BtcD70hfJMr36pvAoQKEJ4=";
```

I still get this hash miss match. 

```
materialize> warning: skipping suspicious writable file '/nix/store/cfziwncdlhvazgckgzkwly4w640p4y7x-materialize-0.7.1-vendor.tar.gz'
error: build of '/nix/store/nd45k5pqkg9z8z3gihqs6d4ggrh5j5jm-materialize-0.7.1-vendor.tar.gz.drv' on 'ssh://clara.r' failed: error: hash mismatch in fixed-output derivation '/nix/store/nd45k5pqkg9z8z3gihqs6d4ggrh5j5jm-materialize-0.7.1-vendor.tar.gz.drv':
                specified: sha256-6bObwtUGTLG8oCNzRnW31gFhb4yBwqDkoijkivPY1z0=
                   got:    sha256-5slgICqLZFqxPymgHvq98BtcD70hfJMr36pvAoQKEJ4=
error: builder for '/nix/store/nd45k5pqkg9z8z3gihqs6d4ggrh5j5jm-materialize-0.7.1-vendor.tar.gz.drv' failed with exit code 1;
```
