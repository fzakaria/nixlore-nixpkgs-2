From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamripper: fix cross compilation
Date: Thu, 06 Apr 2023 09:48:11 +0000
Message-ID: <224900.rc1159558101@nixpkgs.nixlore.dev>
In-Reply-To: <224900.patch.976e85466510@nixpkgs.nixlore.dev>
References: <224900@nixpkgs.nixlore.dev> <224900.patch.976e85466510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224900#discussion_r1159558101
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/streamripper/default.nix b/pkgs/applications/audio/streamripper/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ glib libogg libvorbis libmad ];
>  
> +  makeFlags = [
> +    "AR=${stdenv.cc.bintools.targetPrefix}ar"  # for cross

```suggestion
    "AR:=$(AR)"
```
