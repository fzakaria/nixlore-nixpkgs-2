From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: include autoPatchelfHook only on Linux
Date: Fri, 27 May 2022 15:45:26 +0000
Message-ID: <173376.rc883735721@nixpkgs.nixlore.dev>
In-Reply-To: <173376.patch.b0663a3dc326@nixpkgs.nixlore.dev>
References: <173376@nixpkgs.nixlore.dev> <173376.patch.b0663a3dc326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173376#discussion_r883735721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
> @@ -2,33 +2,34 @@
> [...]
> -    pkgs_i686.glibc
> -    pkgs.expat
> -    pkgs.freetype
> -    pkgs.nss
> -    pkgs.nspr
> -    pkgs.alsa-lib
> -  ];
> +  buildInputs = [ makeWrapper ] ++ lib.optionals (os == "linux") (with pkgs; [

```suggestion
  buildInputs = [ makeWrapper ]
    ++ lib.optionals (os == "linux") (with pkgs; [
```
