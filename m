From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Sun, 04 Sep 2022 22:10:58 +0000
Message-ID: <189762.rc962375789@nixpkgs.nixlore.dev>
In-Reply-To: <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev> <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#discussion_r962375789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "opencascade-occt_7.4";
> +  version = "7.4.0p1";
> +  commit = "V${builtins.replaceStrings ["."] ["_"] version}";
> +
> +  src = fetchurl {
> +    name = "occt-${commit}.tar.gz";
> +    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";

```suggestion
  commit = "";

  src = fetchurl {
    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=V${builtins.replaceStrings ["."] ["_"] version};sf=tgz";
```
