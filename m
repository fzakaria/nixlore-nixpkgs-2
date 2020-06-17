From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 11.3 -> 12.0
Date: Wed, 17 Jun 2020 15:45:44 +0000
Message-ID: <89492.rc441646752@nixpkgs.nixlore.dev>
In-Reply-To: <89492.patch.8899d9a36fc4@nixpkgs.nixlore.dev>
References: <89492@nixpkgs.nixlore.dev> <89492.patch.8899d9a36fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89492#discussion_r441646752
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, fetchurl, makeWrapper, makeDesktopItem, which, unzip, libicns, imagemagick
> -, jdk, perl, python
> +, jdk11, perl, python

I think it would be nicer to keep `jdk` as an argument and use:

```nix
netbeans = callPackage ../applications/editors/netbeans {
  jdk = jdk11;
};
```
in `all-packages.nix`.

This would make it easier and more predictable in case somebody wants to override the JDK.
