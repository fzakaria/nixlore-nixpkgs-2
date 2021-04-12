From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Mon, 12 Apr 2021 14:58:25 +0000
Message-ID: <119172.rc611706196@nixpkgs.nixlore.dev>
In-Reply-To: <119172.rc611244706@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.rc611244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611706196
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,317 @@
> [...]
> +    else if isFloat value then
> +      "CONFIG ${concatStringsSep "." path} FLOAT ${toString value}"
> +    else
> +      "CONFIG ${concatStringsSep "." path} STRING ${toString value}";
> +
> +  mkRecordsConfig = cfg: concatStringsSep "\n" (flatten (mkRecordLine [ ] cfg));
> +  mkPluginConfig = cfg:
> +    concatStringsSep "\n" (map (p: "${p.path} ${p.arg}") cfg);

Fixed.
