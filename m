From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add type
Date: Wed, 27 Jan 2021 19:49:17 +0000
Message-ID: <110882.rc565589173@nixpkgs.nixlore.dev>
In-Reply-To: <110882.patch.3f04d61e6efc@nixpkgs.nixlore.dev>
References: <110882@nixpkgs.nixlore.dev> <110882.patch.3f04d61e6efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110882#discussion_r565589173
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -41,6 +41,7 @@ in {
>  
>          openFilesLimit = mkOption {
>            default = openFilesLimit;
> +          type = types.int;

According to https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LimitCPU=, `infinity` and `4G:16G` are valid for the various `Limit*` tunables (which this option is used for), so:

```suggestion
          type = types.either types.int types.str;
```
