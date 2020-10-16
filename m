From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 18:46:37 +0000
Message-ID: <100660.rc506661255@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506131400@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506131400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506661255
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +let repository = ....;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "your-pkg";
> +  version = "0.1";
> +  name = "${pname}-${version}";
> +  src = ./.;
> +  buildInputs = [ jdk maven makeWrapper ];

I'll add a section on "Choosing the correct JDK" 
The current **mvn** derivation allows overriding _JAVA_HOME_

```bash
❯ cat /nix/store/2hhmmj0vbb5d181nfx2mx3p7k54q44ij-apache-maven-3.6.3/bin/mvn

#! /nix/store/6737cq9nvp4k5r70qcgf61004r0l2g3v-bash-4.4-p23/bin/bash -e
export JAVA_HOME=${JAVA_HOME-'/nix/store/knh4n8fzrslyzgrw6p8nh5v07s0ycznc-openjdk-8u265-ga'}
exec "/nix/store/2hhmmj0vbb5d181nfx2mx3p7k54q44ij-apache-maven-3.6.3/maven/bin/mvn"  "$@"
```

What i've done in the past is just make sure to set JAVA_HOME to the correct JDK (i.e. JDK8 vs JDK11).
An alternative approach would also be to `overrideAttrs`
