From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trousers: 0.3.14 -> 0.3.15
Date: Wed, 27 Jan 2021 10:45:04 +0000
Message-ID: <110897.rc565206358@nixpkgs.nixlore.dev>
In-Reply-To: <110897.rc565053506@nixpkgs.nixlore.dev>
References: <110897@nixpkgs.nixlore.dev> <110897.rc565053506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110897#discussion_r565206358
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/trousers/allow-non-tss-config-file-owner.patch b/pkgs/tools/security/trousers/allow-non-tss-config-file-owner.patch
> @@ -7,10 +7,10 @@ diff -ur trousers-0.3.11.2.orig/src/tcsd/tcsd_conf.c trousers-0.3.11.2/src/tcsd/
> [...]
>  +#ifndef ALLOW_NON_TSS_CONFIG_FILE
>   	/* make sure user/group TSS owns the conf file */
> - 	if (pw->pw_uid != stat_buf.st_uid || grp->gr_gid != stat_buf.st_gid) {
> + 	if (stat_buf.st_uid != 0 || grp->gr_gid != stat_buf.st_gid) {
>   		LogError("TCSD config file (%s) must be user/group %s/%s", tcsd_config_file,
>  @@ -775,6 +776,7 @@
> - 		LogError("TCSD config file (%s) must be mode 0600", tcsd_config_file);
> + 		LogError("TCSD config file (%s) must be mode 0640", tcsd_config_file);

Agreed.
It looks like it's this way since the introduction of the package in nixpkgs (#2129). Maybe @alexanderkjeldaas knows why the patch has not been upstreamed?

This probably should be not a blocker to pull in the fixes for the security issues though.
