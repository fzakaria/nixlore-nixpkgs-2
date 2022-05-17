From: "bolt12" <bolt12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added all current available AWS regions
Date: Tue, 17 May 2022 08:56:08 +0000
Message-ID: <172855.rc874554279@nixpkgs.nixlore.dev>
In-Reply-To: <172855.rc874215523@nixpkgs.nixlore.dev>
References: <172855@nixpkgs.nixlore.dev> <172855.rc874215523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172855#discussion_r874554279
X-GitHub-Login: bolt12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -26,12 +26,32 @@ var ${home_region:=eu-west-1}
>  var ${bucket:=nixos-amis}
>  var ${service_role_name:=vmimport}
>  
> -var ${regions:=eu-west-1 eu-west-2 eu-west-3 eu-central-1 eu-north-1
> -         us-east-1 us-east-2 us-west-1 us-west-2
> +# Output of the command:
> +# > aws ec2 describe-regions --all-regions --query "Regions[].{Name:RegionName}" --output text

Great point!
