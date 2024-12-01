From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sun, 01 Dec 2024 10:06:02 +0000
Message-ID: <97152.rc1864808441@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r1864808441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,289 @@
> [...]
> +        {
> +          DynamicUser = "yes";
> +          AmbientCapabilities = [
> +            "CAP_NET_RAW"
> +            "CAP_NET_ADMIN"
> +          ];
> +          ExecStart = ''
> +            ${cfg.package}/bin/packetbeat \

```suggestion
            ${lib.getExe cfg.package} \
```
