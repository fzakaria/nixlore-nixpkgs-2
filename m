From: "ign0tus" <ign0tus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix: WakeOnLan policy
Date: Thu, 28 Sep 2023 18:12:43 +0000
Message-ID: <257510.rc1340515501@nixpkgs.nixlore.dev>
In-Reply-To: <257510.rc1339950696@nixpkgs.nixlore.dev>
References: <257510@nixpkgs.nixlore.dev> <257510.rc1339950696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257510#discussion_r1340515501
X-GitHub-Login: ign0tus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -80,6 +80,10 @@ in rec {
>      optional (attr ? ${name} && !elem attr.${name} values)
>        "Systemd ${group} field `${name}' cannot have value `${toString attr.${name}}'.";
>  
> +  assertValuesAllOfOr = name: values: default:  group: attr:

Sorry for the inconvenience, I also adjusted the 2nd commit to only allow certain values by using `listOf enum [...]` as the type for the option to detect misconfigurations early.
