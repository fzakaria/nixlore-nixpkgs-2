From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Fri, 17 Sep 2021 23:35:11 +0000
Message-ID: <137929.rc711400424@nixpkgs.nixlore.dev>
In-Reply-To: <137929.rc711393020@nixpkgs.nixlore.dev>
References: <137929@nixpkgs.nixlore.dev> <137929.rc711393020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929#discussion_r711400424
X-GitHub-Login: nrdxp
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

from the bash man page:
```
-v varname
    True if the shell variable varname is set (has been assigned a value). 
```

Basically if this variable is set to any value, then the script will not try and make the AMIs public.
