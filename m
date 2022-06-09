From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Thu, 09 Jun 2022 18:14:02 +0000
Message-ID: <176464.rc893822940@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc892863099@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc892863099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r893822940
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/giscanner-ignore-error-return-codes-from-ldd-wrapper.patch b/pkgs/development/libraries/gobject-introspection/giscanner-ignore-error-return-codes-from-ldd-wrapper.patch
> @@ -0,0 +1,30 @@
> [...]
> +--- a/giscanner/shlibs.py
> ++++ b/giscanner/shlibs.py
> +@@ -103,7 +103,7 @@ def _resolve_non_libtool(options, binary, libraries):
> +             args.extend(['otool', '-L', binary.args[0]])
> +         else:
> +             args.extend(['ldd', binary.args[0]])
> +-        output = subprocess.check_output(args)
> ++        output = subprocess.run(args, check=False, stdout=subprocess.PIPE).stdout

idk if we even need this patch, lets try running without it for a while?
