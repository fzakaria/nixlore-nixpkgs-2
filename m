From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: 1.12 -> 1.16
Date: Thu, 11 Jun 2020 18:46:54 +0000
Message-ID: <90098.rc438998180@nixpkgs.nixlore.dev>
In-Reply-To: <90098.patch.a9a0e6458b96@nixpkgs.nixlore.dev>
References: <90098@nixpkgs.nixlore.dev> <90098.patch.a9a0e6458b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90098#discussion_r438998180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asio/generic.nix b/pkgs/development/libraries/asio/generic.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation {
>      homepage = "http://asio.sourceforge.net/";
>      description = "Cross-platform C++ library for network and low-level I/O programming";
>      license = licenses.boost;
> -    broken = stdenv.isDarwin;  # test when updating to >=1.12.1
> +    broken = stdenv.isDarwin && version < "1.16.1";

```suggestion
    broken = stdenv.isDarwin && stdenv.lib.versionOlder version "1.16.1";
```
otherwise it's doing a simple string comparison:
```
nix-repl> lib.versionOlder "1.2" "1.11"
true
nix-repl> "1.2" < "1.11"
false
```
