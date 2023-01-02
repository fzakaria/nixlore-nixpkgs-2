From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.*: Enable on aarch64-linux
Date: Mon, 02 Jan 2023 13:52:39 +0000
Message-ID: <205940.rc1060046210@nixpkgs.nixlore.dev>
In-Reply-To: <205940.rc1059695436@nixpkgs.nixlore.dev>
References: <205940@nixpkgs.nixlore.dev> <205940.rc1059695436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205940#discussion_r1060046210
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -61,15 +72,18 @@ in rec {
> [...]
>        };
>    };
>  
>    ### Eclipse Scala SDK
>  
>    eclipse-scala-sdk =
> -    buildEclipseUnversioned.override { jdk = jdk8; gtk = gtk2; } {
> +    (buildEclipseUnversioned.override { jdk = jdk8; gtk = gtk2; } {

With the `gtk = gtk2;` override removed:

```
↪ env HOME=(mktemp -d) /nix/store/bmvxdyzkks7pakxi17chyzfphxar0zjs-eclipse-scala-sdk-4.7.0/bin/eclipse 
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=384m; support was removed in 8.0

(java:204621): Gtk-ERROR **: 14:44:30.670: GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported
```
