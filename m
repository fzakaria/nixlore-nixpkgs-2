From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/networkd: add/update Link/Netdev Options
Date: Sat, 15 Jan 2022 21:14:41 +0000
Message-ID: <154207.rc785352684@nixpkgs.nixlore.dev>
In-Reply-To: <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev> <154207.patch.94bae00848d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207#discussion_r785352684
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -67,12 +83,38 @@ let
> [...]
>  
> +      macvlanChecks = [
> +        (assertOnlyFields [
> +          "Mode"
> +          "SourceMACAddress"
> +          "BroadcastMulticastQueueLength"
> +        ])
> +        (assertValueOneOf "Mode" ["private" "vepa" "bridge" "passthru" "source"])

```suggestion
        (assertValueOneOf "Mode" ["private" "vepa" "bridge" "passthru" "source"])
        (assertInt "BroadcastMulticastQueueLength")
        (assertRange "BroadcastMulticastQueueLength" 0 4294967294)
```

regarding https://github.com/NixOS/nixpkgs/pull/154207/files#r780910837
