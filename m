From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs: use -no-hardlinks for reproducible squashfs images
Date: Sat, 27 Feb 2021 14:59:28 +0000
Message-ID: <114454.rc584136270@nixpkgs.nixlore.dev>
In-Reply-To: <114454.patch.1521c83dc429@nixpkgs.nixlore.dev>
References: <114454@nixpkgs.nixlore.dev> <114454.patch.1521c83dc429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114454#discussion_r584136270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs/0001-Mksquashfs-add-no-hardlinks-option.patch b/pkgs/tools/filesystems/squashfs/0001-Mksquashfs-add-no-hardlinks-option.patch
> @@ -0,0 +1,76 @@
> [...]
> + 				strcmp(argv[i], "-fstime") == 0) {
> + 			if((++i == argc) || !parse_num_unsigned(argv[i], &mkfs_time)) {
> + 				ERROR("%s: %s missing or invalid time value\n", argv[0], argv[i - 1]);
> +@@ -5893,6 +5898,7 @@ printOptions:
> + 				"files larger than block size\n");
> + 			ERROR("-no-duplicates\t\tdo not perform duplicate "
> + 				"checking\n");
> ++	                ERROR("-no-hardlinks\t\tdo not hardlink files, instead store duplicates\n");

```suggestion
+					ERROR("-no-hardlinks\t\tdo not hardlink files, instead store duplicates\n");
```
spaces to tabs.
