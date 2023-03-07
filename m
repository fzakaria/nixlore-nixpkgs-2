From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nixos/networkd: add some missing options
Date: Tue, 07 Mar 2023 21:49:20 +0000
Message-ID: <218721.rc1128634471@nixpkgs.nixlore.dev>
In-Reply-To: <218721.rc1127396292@nixpkgs.nixlore.dev>
References: <218721@nixpkgs.nixlore.dev> <218721.rc1127396292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218721#discussion_r1128634471
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -918,6 +953,465 @@ let
> [...]
> +        ])
> +        (assertValueOneOf "Mode" [ "datagram" "connected" ])
> +        (assertValueOneOf "IgnoreUserspaceMulticastGroup" boolValues)
> +      ];
> +
> +      sectionQDisc = checkUnitConfig "QDisc" [
> +        (assertOnlyFields [
> +          "Parent"

If I add `(assertHasField  "Parent")` here, evaluation fails with 
```
trace: Systemd QDisc field `Parent' must exist.                                                                                                  
error: A definition for option `systemd.network.networks.eth.qdiscConfig' is not of type `attribute set of (systemd option)'. Definition values: 
       - In `/nix/store/wz6iqmpsbn6iqcm7khfmglai9r7v5nks-source/nixos/modules/system/boot/networkd.nix': { }
```
for units without a `sectionQDisc` attribute. Is there a way to only perform the check when the setting is not `{ }`?
