From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS: Document impurity issues with boot.binfmt.emulatedSystems
Date: Tue, 09 Nov 2021 20:56:09 +0000
Message-ID: <142778.rc746032337@nixpkgs.nixlore.dev>
In-Reply-To: <142778.rc746025259@nixpkgs.nixlore.dev>
References: <142778@nixpkgs.nixlore.dev> <142778.rc746025259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142778#discussion_r746032337
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -248,6 +248,7 @@ in {
>          description = ''
>            List of systems to emulate. Will also configure Nix to
>            support your new systems.
> +          Warning: the builder can execute all emulated systems within the same build, which introduces impurities in the case of cross compilation.

It definitely does introduce impurity.
