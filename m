From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1, refactor
Date: Mon, 03 Jul 2023 19:17:48 +0000
Message-ID: <231195.rc1251213457@nixpkgs.nixlore.dev>
In-Reply-To: <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
References: <231195@nixpkgs.nixlore.dev> <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231195#discussion_r1251213457
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -21,106 +22,90 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ciscoPacketTracer8";
>  
> -  fhs = buildFHSEnv {
> -    name = "packettracer8";
> -    runScript = "${ptFiles}/bin/packettracer";
> -    targetPkgs = pkgs: [ libudev0-shim ];
> +  version = "8.2.1";

I understand and largely aggree with the hashes dictionary.
However, I would vote for parameterize this.

But not today.
