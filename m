From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 07:41:59 +0000
Message-ID: <100660.rc506131400@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510224612@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510224612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506131400
X-GitHub-Login: doronbehar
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

Technically they aren't needed as they are referenced thanks to the `makeWrapper` call.

```suggestion
  buildInputs = [ makeWrapper ];
```
