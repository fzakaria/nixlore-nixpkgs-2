From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Tue, 22 Nov 2022 22:36:11 +0000
Message-ID: <201248.rc1029882650@nixpkgs.nixlore.dev>
In-Reply-To: <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029882650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
> +    else if stdenv.hostPlatform.system == "i686-linux" then "i386"
> +         else throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +  kyodialog_version = "9.2-0";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "cups-kyodialog";
> +  version = "${builtins.replaceStrings ["-"] ["."] kyodialog_version}-20220928";

```suggestion
  kyodialog_version = "9.2";
  date = "20220928";
in
stdenv.mkDerivation rec {
  pname = "cups-kyodialog";
  version = "${kyodialog_version}-${date}";
```

The -0 is an artifact from debian and most likely hardcoded everywhere
