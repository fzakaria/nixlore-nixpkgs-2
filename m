From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonixd: init at 0.14.0
Date: Sun, 10 Apr 2022 10:50:53 +0000
Message-ID: <148714.rc846758703@nixpkgs.nixlore.dev>
In-Reply-To: <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
References: <148714@nixpkgs.nixlore.dev> <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148714#discussion_r846758703
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/jeffvli/sonixd/releases/download/v${version}/Sonixd-${version}-linux-x86_64.AppImage";
> +    sha256 = "sha256-q+26Ut5wN9gFDBdqirR+he/ppu/b1wiqq23WkcRAQd4=";
> +  };
> +
> +in
> +appimageTools.wrapType2 {

```suggestion
appimageTools.wrapType2 rec {
```
with this we could move everything down and remove the `let...in`
