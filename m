From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 17:09:51 +0000
Message-ID: <234122.rc1228452506@nixpkgs.nixlore.dev>
In-Reply-To: <234122.patch.71fc5f5363c0@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.patch.71fc5f5363c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1228452506
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./0002-Fix-install-name-Darwin.patch ];
>  
> +  # HACK `propagatedSandboxProfile` does not appear to actually propagate the sandbox profile

```suggestion
  # HACK `propagatedSandboxProfile` does not appear to actually propagate the sandbox profile from `qt5.qtbase`
```
