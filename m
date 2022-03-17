From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Thu, 17 Mar 2022 20:14:57 +0000
Message-ID: <164034.rc829462637@nixpkgs.nixlore.dev>
In-Reply-To: <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.patch.85874efcb01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r829462637
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -592,97 +639,109 @@ sub pathToUnitName {
> [...]
> +if ($cur_systemd_system_config ne $new_systemd_system_config) {
> +    $restart_systemd = 1;
>  }
>  
> -
> -sub filterUnits {
> +# Takes an array of unit names and returns an array with the same elements,
> +# but all units that are also in the global variable `units_to_filter` removed.

```suggestion
# except all units that are also in the global variable `units_to_filter`.
```
