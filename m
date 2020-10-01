From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Thu, 01 Oct 2020 21:49:26 +0000
Message-ID: <99319.rc498530476@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498530476
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  name = "msglint-1.04";

By convention, the package name and the version are separated in two variables. This might has the advantage for the `version` variable to be used within the `src` `url`.

```suggestion
  pname = "msglint";
  version = "1.04";
```

Next to this suggestion, you could add `rec` to the derivation and put the `${version}` within the source's `url`.
