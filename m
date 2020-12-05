From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Sat, 05 Dec 2020 17:54:26 +0000
Message-ID: <106000.rc536831486@nixpkgs.nixlore.dev>
In-Reply-To: <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r536831486
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
> @@ -1,15 +1,20 @@
> [...]
>  , sha512 ? ""
>  }:
> +
>  stdenv.mkDerivation rec {
>  
>    inherit name;
> -  extid = "${src.outputHash}@${name}";
> +  extid = "12345@${name}";

```suggestion
  extid = if fixedExtid == null then "nixos@${name}" else fixedExtid;
```
