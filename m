From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 20:59:55 +0000
Message-ID: <176464.rc892863099@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.944781be23e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892863099
X-GitHub-Login: Mindavi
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

Meh, this is not really nice since it may also ignore any _real_ errors too :/
