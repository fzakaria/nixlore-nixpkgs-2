From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk17: init at 17.0.3.1
Date: Tue, 24 May 2022 20:25:54 +0000
Message-ID: <174272.rc880921285@nixpkgs.nixlore.dev>
In-Reply-To: <174272.patch.9afa9bed861e@nixpkgs.nixlore.dev>
References: <174272@nixpkgs.nixlore.dev> <174272.patch.9afa9bed861e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174272#discussion_r880921285
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/oraclejdk/jdk17-linux.nix b/pkgs/development/compilers/oraclejdk/jdk17-linux.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +let result = stdenv.mkDerivation rec {
> +  pname = "oraclejdk";
> +  version = "17.0.3.1";
> +
> +  src = fetchzip {
> +    name = "jdk-${version}_linux-x64_bin.tar.gz";
> +    url = "https://www.oracle.com/java/technologies/downloads/#java17";

With this URL I get the following error:

```builder for '/nix/store/3iixmm7982ry728cjigxv5hdkqwwdkw9-jdk-17.0.3.1_linux-x64_bin.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       > trying https://www.oracle.com/java/technologies/downloads/#java17
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100  148k    0  148k    0     0   951k      0 --:--:-- --:--:-- --:--:--  958k
       > unpacking source archive /tmp/nix-build-jdk-17.0.3.1_linux-x64_bin.tar.gz.drv-0/#java17
       > tar: This does not look like a tar archive
       > tar: Skipping to next header
       > tar: Exiting with failure status due to previous errors
       > do not know how to unpack source archive /tmp/nix-build-jdk-17.0.3.1_linux-x64_bin.tar.gz.drv-0/#java17
       For full logs, run 'nix log /nix/store/3iixmm7982ry728cjigxv5hdkqwwdkw9-jdk-17.0.3.1_linux-x64_bin.tar.gz.drv'.
```
