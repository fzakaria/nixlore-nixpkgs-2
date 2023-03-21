From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Tue, 21 Mar 2023 22:03:42 +0000
Message-ID: <222372.rc1144035024@nixpkgs.nixlore.dev>
In-Reply-To: <222372.patch.cbc539c19fb9@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev> <222372.patch.cbc539c19fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#discussion_r1144035024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/openssl-sse.nix b/nixos/tests/nextcloud/openssl-sse.nix
> @@ -71,12 +72,15 @@ in {
> [...]
> +        read_existing_file_test = nextcloudwithopenssl1.fail if nextcloud_version < 26 else nextcloudwithopenssl1.succeed
> +        read_existing_file_test("${withRcloneEnv3} ${pkgs.rclone}/bin/rclone cat nextcloud:test-shared-file >&2")
>          nextcloudwithopenssl1.succeed("nextcloud-occ encryption:disable")
>          nextcloudwithopenssl1.succeed("${copySharedFile3}")
>          nextcloudwithopenssl1.succeed("grep bye /var/lib/nextcloud/data/root/files/test-shared-file2")
>          nextcloudwithopenssl1.succeed("${withRcloneEnv3} ${pkgs.rclone}/bin/rclone cat nextcloud:test-shared-file2 | grep bye")
> 
> +

Why the random newline?
