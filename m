From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.11.0 -> 0.12.0
Date: Thu, 25 Feb 2021 21:45:20 +0000
Message-ID: <114329.rc583223682@nixpkgs.nixlore.dev>
In-Reply-To: <114329.patch.babc41c660eb@nixpkgs.nixlore.dev>
References: <114329@nixpkgs.nixlore.dev> <114329.patch.babc41c660eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114329#discussion_r583223682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -3,16 +3,21 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "13zmx9wzv29z0np3agx4rsz1j9pgrvlnngjsb971i1dnzwv5l3hf";
> +    sha256 = "07gxf56g45gj2arvdnrr9656i9ykhy1y6k6zdlni1sa3aa2x2bbf";
>    };
>  
> -  vendorSha256 = "09sa5jpdj73w595c063mib14132zacswh54nmjqp2n440cflmwjh";
> +  patches = [
> +    # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox

I can confirm that this is due to sandboxing. Seems to boil down to calling `lchown` while restoring.
