From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidepid: remove module, it's broken
Date: Sun, 21 Feb 2021 12:25:39 +0000
Message-ID: <111635.rc579799624@nixpkgs.nixlore.dev>
In-Reply-To: <111635.patch.893d911b5535@nixpkgs.nixlore.dev>
References: <111635@nixpkgs.nixlore.dev> <111635.patch.893d911b5535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111635#discussion_r579799624
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -71,6 +71,11 @@ with lib;
>  
>      (mkRemovedOptionModule [ "services" "seeks" ] "")
>  
> +    (mkRemovedOptionModule [ "security" "hideProcessInformation" ] ''
> +        The hidepid module was removed, since the underlying machinery
> +        is broken when using cgroups-v2 / systemd.

```suggestion
        is broken when using cgroups-v2.
```

cgroupv2 is a kernel feature, not a systemd feature. systemd is only one thing mounting the cgroup hierarchy.
