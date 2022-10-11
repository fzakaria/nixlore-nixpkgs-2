From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Tue, 11 Oct 2022 13:04:02 +0000
Message-ID: <194034.rc992300046@nixpkgs.nixlore.dev>
In-Reply-To: <194034.rc991687940@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev> <194034.rc991687940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#discussion_r992300046
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3fs-fuse.nix b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
> @@ -0,0 +1,100 @@
> [...]
> +        nameValuePair
> +          "s3fs-${name}" {
> +            description = "S3FS mount";
> +            wantedBy = [ "multi-user.target" ];
> +            serviceConfig = {
> +              ExecStartPre = [
> +                "${pkgs.coreutils}/bin/mkdir -m 0500 -pv ${mount}"
> +                "${pkgs.e2fsprogs}/bin/chattr +i ${mount}"  # Stop files being accidentally written to unmounted directory

Should I remove it or what do you suggest?
