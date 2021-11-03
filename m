From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filebeat service
Date: Wed, 03 Nov 2021 17:03:23 +0000
Message-ID: <144122.rc742154960@nixpkgs.nixlore.dev>
In-Reply-To: <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
References: <144122@nixpkgs.nixlore.dev> <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144122#discussion_r742154960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -0,0 +1,74 @@
> [...]
> +        #       https://discuss.elastic.co/t/filebeat-prospectors-has-been-removed/205563
> +        default = ''
> +          filebeat.prospectors:
> +          - type: log
> +            enabled: true
> +            paths:
> +            - /var/log/*.log
> +        '';

Defaults are tricky, because they disappear when people set a (non-default) value. Maybe it should be empty.
