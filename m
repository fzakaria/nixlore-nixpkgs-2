From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: darwin fixes
Date: Mon, 10 Apr 2023 10:47:58 +0000
Message-ID: <225548.rc1161627053@nixpkgs.nixlore.dev>
In-Reply-To: <225548.patch.f5ee73c1b761@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev> <225548.patch.f5ee73c1b761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548#discussion_r1161627053
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -28,20 +28,20 @@ stdenv.mkDerivation rec {
> [...]
>      m17n_lib
>  
>      fcitx5
>      fcitx5-gtk
>      ibus
> -  ] ++ lib.optionals (stdenv.system != "aarch64-linux") [
> -    # FIXME Currently broken on aarch64-linux
> +  ] ++ lib.optionals (!stdenv.isAarch64 && !stdenv.isDarwin) [

```suggestion
  ] ++ lib.optionals (!stdenv.isDarwin) [
```
