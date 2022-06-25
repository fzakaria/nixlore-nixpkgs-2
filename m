From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 25 Jun 2022 18:47:30 +0000
Message-ID: <175919.rc906713137@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r906713137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      django = super.django_4;
> +      fido2 = let
> +        version = "0.9.3";
> +      in super.fido2.overridePythonAttrs(old: {
> +        inherit version;
> +        src = super.fetchPypi {
> +          pname = "fido2";
> +          inherit version;

```suggestion
      fido2 = super.fido2.overridePythonAttrs(old: rec {
        version = "0.9.3";
        src = super.fetchPypi {
          pname = "fido2";
          inherit version;
```
