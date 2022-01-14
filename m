From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: 8.0.1 -> 8.1.0
Date: Fri, 14 Jan 2022 00:34:16 +0000
Message-ID: <154797.rc784426227@nixpkgs.nixlore.dev>
In-Reply-To: <154797.rc783535557@nixpkgs.nixlore.dev>
References: <154797@nixpkgs.nixlore.dev> <154797.rc783535557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154797#discussion_r784426227
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -27,16 +27,16 @@
> [...]
>      name = "PacketTracer8Drv";
>      inherit version;
>  
>      dontUnpack = true;
>      src = requireFile {
> -      name = "CiscoPacketTracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";
> -      sha256 = "77a25351b016faed7c78959819c16c7013caa89c6b1872cb888cd96edd259140";
> +      name = "Cisco_Packet_Tracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";

I got `Cisco_Packet_Tracer_810_Ubuntu_64bit_2eb10bc3f0.deb` as original filename when downloading, making things even worse. I didn't really had an Idea on how to handle that, so I decided to just strip the hash.

Next best alternative might be to have it as an overridable option, maybe? That makes it easier to customize, and this package is nonetheless never built on hydra.
