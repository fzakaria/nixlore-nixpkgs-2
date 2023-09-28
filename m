From: "ign0tus" <ign0tus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix: WakeOnLan policy
Date: Thu, 28 Sep 2023 15:03:51 +0000
Message-ID: <257510.rc1340299520@nixpkgs.nixlore.dev>
In-Reply-To: <257510.rc1339950696@nixpkgs.nixlore.dev>
References: <257510@nixpkgs.nixlore.dev> <257510.rc1339950696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257510#discussion_r1340299520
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

I agree, that fits much better. I'll adjust it directly in the appropriate commit so as not to mess up the history.
