From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Thu, 29 Jun 2023 18:09:23 +0000
Message-ID: <240246.rc1246953798@nixpkgs.nixlore.dev>
In-Reply-To: <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.patch.0fab94a84469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1246953798
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -90,5 +77,6 @@ python3Packages.buildPythonApplication rec {
>  
>    passthru = {
>      shellPath = "/bin/xonsh";

My NixOS configuration (https://github.com/SamLukeYes/nixos/commit/7bf704df6ea851ff68a3ad005f24178ee84e8e64) fails to build with this change.

```
error: /nix/store/0bq90g80r0b1s9s8ipznsh1azhsl8swp-xonsh-0.14.0 is not a shell package
```

Perhaps the wrapper package should pass through `shellPath`, I suppose.
