From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix: Support for 5.4
Date: Sat, 13 Nov 2021 01:24:44 +0000
Message-ID: <145502.rc748662732@nixpkgs.nixlore.dev>
In-Reply-To: <145502.patch.94421a01682d@nixpkgs.nixlore.dev>
References: <145502@nixpkgs.nixlore.dev> <145502.patch.94421a01682d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145502#discussion_r748662732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
> @@ -12,7 +12,10 @@ import ./versions.nix ({ version, sha256 }:
>  
>      modRoot = "src/go";
>  
> -    vendorSha256 = "1417qi061xc4m55z0vz420fr7qpi24kw5yj9wq7iic92smakgkjn";
> +    vendorSha256 =
> +        if "${lib.versions.majorMinor version}" == "5.0" then "1417qi061xc4m55z0vz420fr7qpi24kw5yj9wq7iic92smakgkjn"
> +        else if "${lib.versions.majorMinor version}" == "5.4" then "17hx0lnxvc4vlsdp7h66x95rwwh5skk3kynphm605klfix4hjs2k"
> +        else throw "unsupported version ${version} for zabbix-agent2";

Please passthru the vendor sha from versions instead of doing this.
