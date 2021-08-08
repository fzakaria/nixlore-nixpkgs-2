From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Sun, 08 Aug 2021 23:56:11 +0000
Message-ID: <133189.rc684848194@nixpkgs.nixlore.dev>
In-Reply-To: <133189.patch.9fea6d4c8551@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev> <133189.patch.9fea6d4c8551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#discussion_r684848194
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bird.nix b/nixos/modules/services/monitoring/prometheus/exporters/bird.nix
> @@ -41,6 +41,8 @@ in
>            -format.new=${if cfg.newMetricFormat then "true" else "false"} \
>            ${concatStringsSep " \\\n  " cfg.extraFlags}
>        '';
> +      # Need AF_UNIX to collect data
> +      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];

```suggestion
      RestrictAddressFamilies = [
        # Requires AF_UNIX to collect data
        "AF_UNIX" 
      ];
```

Lists are additive in NixOS, so no need to track `AF_INET` and `AF_INET6` twice.
