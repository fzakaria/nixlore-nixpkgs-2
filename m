From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add TransmitQueues and TransmitQueueLength
Date: Sat, 06 May 2023 18:12:03 +0000
Message-ID: <230256.rc1186729202@nixpkgs.nixlore.dev>
In-Reply-To: <230256.patch.aa8eff129d11@nixpkgs.nixlore.dev>
References: <230256@nixpkgs.nixlore.dev> <230256.patch.aa8eff129d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230256#discussion_r1186729202
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -96,6 +98,8 @@ let
>          (assertRange "CombinedChannels" 1 4294967295)
>          (assertInt "RxBufferSize")
>          (assertInt "TxBufferSize")
> +        (assertInt "TransmitQueues")
> +        (assertInt "TransmitQueueLength")

```suggestion
        (assertRange "ReceiveQueues" 1 4096)
        (assertRange "TransmitQueues" 1 4096)
        (assertRange "TransmitQueueLength" 1 4294967294)
```

https://www.freedesktop.org/software/systemd/man/systemd.link.html#TransmitQueues=
