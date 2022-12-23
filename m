From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-22.11 - iteration 2 - 2022-12-19
Date: Fri, 23 Dec 2022 10:44:28 +0000
Message-ID: <206838.rc1056236548@nixpkgs.nixlore.dev>
In-Reply-To: <206838.rc1056232289@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev> <206838.rc1056232289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838#discussion_r1056236548
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-8x1EW0jmfihM8gZxfMFwq2PL5P1/eagnk7dyKF54/bs=";
>    };
>  
> +  patches = [
> +    ./3.39.4-autoconf-CVE-2022-46908.patch

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc0b6ea0fa07..ec31ff664670 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22660,6 +22660,7 @@ with pkgs;
       rev = "version-${version}";
       sha256 = "1aw1naa5y25ial251f74h039pgcz92p4b3994jvfzqpjlz06qwvw";
     };
+    patches = [ ];
     nativeBuildInputs = [ tcl ];
     configureFlags = oldAttrs.configureFlags ++ [
       "--enable-replication"
```
