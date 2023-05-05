From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Fri, 05 May 2023 19:48:48 +0000
Message-ID: <194034.rc1186450403@nixpkgs.nixlore.dev>
In-Reply-To: <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev> <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#discussion_r1186450403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3fs-fuse.nix b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
> @@ -0,0 +1,113 @@
> [...]
> +            serviceConfig = {
> +              ExecStartPre = [
> +                "${pkgs.coreutils}/bin/mkdir -m 0500 -pv ${mount}"
> +              ] ++ optional mountSet.useChattr (
> +                "${pkgs.e2fsprogs}/bin/chattr +i ${mount}" # make mount point immutable so that it is not accidentally deleted
> +              );
> +              ExecStart =
> +                "${cfg.package}/bin/s3fs ${bucket} ${mount} -f "

```suggestion
              ExecStart = "${cfg.package}/bin/s3fs ${bucket} ${mount} -f "
```
