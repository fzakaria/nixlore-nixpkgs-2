From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Wed, 25 Nov 2020 03:59:36 +0000
Message-ID: <104662.rc530093142@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r538139939@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r538139939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r530093142
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,11 +1,14 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "aacgain-1.9.0";
> +let
> +  pname = "aacgain";
> +  version = "1.9.0";
> +in stdenv.mkDerivation rec {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "aacgain";
  version = "1.9.0";
```
