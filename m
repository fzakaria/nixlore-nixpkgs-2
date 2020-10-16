From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 18:30:44 +0000
Message-ID: <100660.rc506653862@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506130288@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506130288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506653862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "your-pkg";
> +  version = "0.1";
> +  name = "${pname}-${version}";
> +  src = ./.;
> +  buildInputs = [ jdk maven makeWrapper ];
> +  buildPhase = ''
> +    echo "Using repository ${repository}"

This is really not a bad idea to print, for easy troubleshooting when packaging. If `stdenv.mkDerivation` should set the bar, this logging is more useful than most of what's printed.
