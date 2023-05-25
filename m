From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Thu, 25 May 2023 16:28:19 +0000
Message-ID: <160802.rc1205761609@nixpkgs.nixlore.dev>
In-Reply-To: <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev> <160802.patch.ca5b9dc54a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#discussion_r1205761609
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -145,7 +155,10 @@ stdenv.mkDerivation rec {
>      "--cross-prefix=${stdenv.cc.targetPrefix}"
>      "--cpu=${stdenv.hostPlatform.uname.processor}"
>      (lib.enableFeature guestAgentSupport "guest-agent")
> -  ] ++ lib.optional numaSupport "--enable-numa"
> +  ] ++ lib.optional enableDocs "--enable-docs"

Let's use `lib.enableFeature` and friends for new options, like it done for `guestAgentSupport` above.
