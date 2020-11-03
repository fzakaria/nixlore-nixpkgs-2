From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Tue, 03 Nov 2020 16:15:13 +0000
Message-ID: <98383.rc516787507@nixpkgs.nixlore.dev>
In-Reply-To: <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r516787507
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -0,0 +1,19 @@
> [...]
> +}:
> +
> +let
> +  jre = runCommand "${jdk.name}-jre" rec {
> +    nativeBuildInputs = [ patchelf ];
> +    buildInputs = [ jdk ];
> +    passthru = {
> +      home = "${jre}";

What's the purpose of the `.home` attribute? Is it used somewhere? Can we rename it to `jre.jreHome` or `jre.javaHome`?
