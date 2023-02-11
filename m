From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 11:23:25 +0000
Message-ID: <208866.rc1103607935@nixpkgs.nixlore.dev>
In-Reply-To: <208866.rc1102700588@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev> <208866.rc1102700588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#discussion_r1103607935
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/workbench/do-not-copy-source-perms.patch b/pkgs/development/tools/workbench/do-not-copy-source-perms.patch
> @@ -0,0 +1,24 @@
> [...]
> +--- a/src/langs/vala/vala.js
> ++++ b/src/langs/vala/vala.js
> +@@ -12,7 +12,7 @@ export function setup({ data_dir, document }) {
> +
> +   api_file.copy(
> +     Gio.File.new_for_path(data_dir).get_child("workbench.vala"),
> +-    Gio.FileCopyFlags.OVERWRITE,
> ++    Gio.FileCopyFlags.OVERWRITE | Gio.FileCopyFlags.TARGET_DEFAULT_PERMS,

Created an upstream PR https://github.com/sonnyp/Workbench/pull/188

Going to use this as a patch for now
