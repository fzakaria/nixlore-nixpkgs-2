From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Tue, 11 Oct 2022 13:02:51 +0000
Message-ID: <194034.rc992298693@nixpkgs.nixlore.dev>
In-Reply-To: <194034.rc991688621@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev> <194034.rc991688621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#discussion_r992298693
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3fs-fuse.nix b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +let
> +  cfg = config.services.s3fs-fuse;
> +
> +  mountModule = types.submodule {
> +    options = {
> +      mountPoint = mkOption {
> +        type = types.str;

I think I tried using path, and if you used a path that did not exist, the rebuild would fail.
Am I wrong or am I missing something?
