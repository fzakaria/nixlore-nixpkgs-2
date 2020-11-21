From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 21 Nov 2020 15:30:39 +0000
Message-ID: <97152.rc528208506@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r528208506
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,256 @@
> [...]
> +    systemd.services.packetbeat = {
> +      description = "Packetbeat log shipper";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = mkMerge [
> +        {
> +          ExecStart = ''
> +            ${cfg.package}/bin/packetbeat \

You mentioned previously that the official systemd unit runs as root in https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467458109, but I believe it's still worth trying to make it work without `root`, because it's really not very good to use `root`. Ideally `DynamicUser` would be nice.
