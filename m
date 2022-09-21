From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 09:16:55 +0000
Message-ID: <189718.rc976267428@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc962305160@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc962305160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r976267428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? true

Right now this enables polkit unconditional on darwin which it didn't before and which currently does not work. I would suggest to accept my change so that someone else can worry about polkit support on darwin and the build does not get broken.
