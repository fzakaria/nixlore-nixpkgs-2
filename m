From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Fri, 07 Oct 2022 09:39:17 +0000
Message-ID: <189718.rc989897010@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc989893367@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc989893367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r989897010
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? false
>  }:
>  
>  stdenv.mkDerivation rec {

I think you mean

```suggestion
  pname = "pcsclite" + lib.optionalString polkitSupport "-with-polkit";
```
