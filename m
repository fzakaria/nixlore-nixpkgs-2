From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ulogd: init at 2.0.7
Date: Sat, 14 Nov 2020 16:57:05 +0000
Message-ID: <103804.rc523439753@nixpkgs.nixlore.dev>
In-Reply-To: <103804.patch.06cfa0c23c15@nixpkgs.nixlore.dev>
References: <103804@nixpkgs.nixlore.dev> <103804.patch.06cfa0c23c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103804#discussion_r523439753
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/ulogd.nix b/nixos/modules/services/logging/ulogd.nix
> @@ -0,0 +1,53 @@
> [...]
> +          [log1]
> +          group=2
> +
> +          [pcap1]
> +          file="/var/log/ulogd.pcap"
> +          sync=1
> +        '';
> +        type = types.lines;

A better idea might be to use this:
```
type = (pkgs.formats.ini {}).type;
```
This way you can specify values as a nix attribute set instead of a string, like so:
```
services.ulogd.config = {
  global.stack = "log1:NFLOG,base1:BASE,pcap1:PCAP";
};
```

If you implement this change then by convention we usually call this type of option `settings` instead of `config`.
