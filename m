From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Thu, 11 Mar 2021 00:10:33 +0000
Message-ID: <115380.rc591971521@nixpkgs.nixlore.dev>
In-Reply-To: <115380.patch.ca4e35218e31@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev> <115380.patch.ca4e35218e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#discussion_r591971521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --replace '-L/usr/local/lib' "" \
> +      --replace 'GIT_VERSION :=' 'GIT_VERSION ?='
> +  '';
> +
> +  makeFlags = [ "GIT_VERSION=\"v${version}\""
> +                (lib.optionalString withThread "THREADS=1")
> +                (lib.optionalString (!withSSL) "NOSSL=1")
> +              ] ++ lib.optional stdenv.isDarwin "NOLDLIBS=1";

```suggestion
  makeFlags = [
    "GIT_VERSION=\"v${version}\""
    (lib.optionalString withThread "THREADS=1")
    (lib.optionalString (!withSSL) "NOSSL=1")
  ] ++ lib.optional stdenv.isDarwin "NOLDLIBS=1";
```
