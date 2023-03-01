From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/opentracker: add declarative configuration
Date: Wed, 01 Mar 2023 10:17:39 +0000
Message-ID: <162013.rc1121470533@nixpkgs.nixlore.dev>
In-Reply-To: <162013.rc1119418681@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev> <162013.rc1119418681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013#discussion_r1121470533
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -3,42 +3,237 @@
> [...]
> +    inherit description;
> +    after = [ "network.target" ];
> +    requiredBy = [ "opentracker.target" ];
> +    partOf = [ "opentracker.target" ];
> +    unitConfig.ReloadPropagatedFrom = [ "opentracker.target" ];
> +    restartIfChanged = true;
> +    serviceConfig = {
> +      ExecStart = "${pkg}/bin/opentracker -f ${configFile}";

No because we must override it to use IPv4 or IPv6.

<https://github.com/NixOS/nixpkgs/blob/6e59ed01b773f54cdad6716b13eed695f9df9465/nixos/modules/services/torrent/opentracker.nix#L222-L225>

<https://github.com/NixOS/nixpkgs/blob/6e59ed01b773f54cdad6716b13eed695f9df9465/nixos/modules/services/torrent/opentracker.nix#L21-L25>
