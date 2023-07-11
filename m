From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened/patches/6.4: init at 6.4.3-hardened1
Date: Tue, 11 Jul 2023 22:56:10 +0000
Message-ID: <242946.rc1260363200@nixpkgs.nixlore.dev>
In-Reply-To: <242946.patch.ad38070be80e@nixpkgs.nixlore.dev>
References: <242946@nixpkgs.nixlore.dev> <242946.patch.ad38070be80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242946#discussion_r1260363200
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/config.nix b/pkgs/os-specific/linux/kernel/hardened/config.nix
> @@ -28,7 +28,7 @@ assert (versionAtLeast version "4.9");
>    #
>    # We set SECURITY_WRITABLE_HOOKS n primarily for documentation purposes; the
>    # config builder fails to detect that it has indeed been unset.
> -  SECURITY_SELINUX_DISABLE = no;
> +  SECURITY_SELINUX_DISABLE = whenOlder "6.4" no; # On 6.4: error: unused option: SECURITY_SELINUX_DISABLE

Trying to find out release notes on the patchset or upstream about the change on this option
