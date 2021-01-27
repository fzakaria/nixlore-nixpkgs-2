From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trousers: 0.3.14 -> 0.3.15
Date: Wed, 27 Jan 2021 19:11:05 +0000
Message-ID: <110897.rc565565509@nixpkgs.nixlore.dev>
In-Reply-To: <110897.rc565053506@nixpkgs.nixlore.dev>
References: <110897@nixpkgs.nixlore.dev> <110897.rc565053506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110897#discussion_r565565509
X-GitHub-Login: jonringer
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

if this is exposed in a module, we can align the user so that it's the same when being used.
