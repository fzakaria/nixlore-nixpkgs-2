From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xtreemfs: add types
Date: Sun, 31 Jan 2021 12:16:57 +0000
Message-ID: <111454.rc567417311@nixpkgs.nixlore.dev>
In-Reply-To: <111454.patch.9489f3450caf@nixpkgs.nixlore.dev>
References: <111454@nixpkgs.nixlore.dev> <111454.patch.9489f3450caf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111454#discussion_r567417311
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/xtreemfs.nix b/nixos/modules/services/network-filesystems/xtreemfs.nix
> @@ -131,12 +135,14 @@ in
> [...]
> +          type = types.port;
>            description = ''
>              Specifies the listen port for the HTTP service that returns the
>              status page.
>            '';
>          };
>          syncMode = mkOption {
> +          type = types.str;

```suggestion
          type = types.enum [ "ASYNC" "SYNC_WRITE_METADATA" "SYNC_WRITE" "FDATASYNC" "ASYNC" ];
```
