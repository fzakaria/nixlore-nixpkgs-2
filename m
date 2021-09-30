From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Thu, 30 Sep 2021 18:39:46 +0000
Message-ID: <137929.rc719666432@nixpkgs.nixlore.dev>
In-Reply-To: <137929.rc711393020@nixpkgs.nixlore.dev>
References: <137929@nixpkgs.nixlore.dev> <137929.rc711393020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929#discussion_r719666432
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -248,7 +273,7 @@ upload_image() {
>          write_state "$state_key" ami_id "$ami_id"
>      fi
>  
> -    make_image_public "$region" "$ami_id"
> +    [[ -v PRIVATE ]] || make_image_public "$region" "$ami_id"

ah, not sure why i couldn't find it
