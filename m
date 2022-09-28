From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Wed, 28 Sep 2022 04:28:01 +0000
Message-ID: <189176.rc981930413@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981930413
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -406,6 +434,7 @@ let
>            ${concatStringsSep " " (
>              [ ''${wg} set "${name}" private-key "${privKey}"'' ]
>              ++ optional (values.listenPort != null) ''listen-port "${toString values.listenPort}"''
> +            ++ optional (values.fwMark != null) ''fwmark "${toString values.fwMark}"''

```suggestion
            ++ optional (values.fwMark != null) ''fwmark "${values.fwMark}"''
```
