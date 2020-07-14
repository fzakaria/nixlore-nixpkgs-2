From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 09:04:58 +0000
Message-ID: <93024.rc454212418@nixpkgs.nixlore.dev>
In-Reply-To: <93024.patch.53a34361afe7@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.patch.53a34361afe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r454212418
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -552,16 +555,26 @@ in {
>            + " mkpart primary 2048M -1s"  # PV2
>            + " set 2 lvm on",
>            "udevadm settle",
> +          "sleep 1",

Maybe add a comment why the sleep is necessary here.
