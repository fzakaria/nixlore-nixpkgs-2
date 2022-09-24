From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.6
Date: Sat, 24 Sep 2022 14:05:42 +0000
Message-ID: <192766.rc979250631@nixpkgs.nixlore.dev>
In-Reply-To: <192766.patch.c157920cf366@nixpkgs.nixlore.dev>
References: <192766@nixpkgs.nixlore.dev> <192766.patch.c157920cf366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192766#discussion_r979250631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/drop-markdown-check.patch b/pkgs/os-specific/linux/firmware/fwupd/drop-markdown-check.patch
> @@ -0,0 +1,34 @@
> [...]
> +@@ -539,18 +539,12 @@ fwupd_gir = []
> + gir_dep = dependency('gobject-introspection-1.0', required: get_option('introspection'))
> + introspection = get_option('introspection').disable_auto_if(host_machine.system() != 'linux').disable_auto_if(not gir_dep.found())
> + 
> +-markdown_version = run_command(
> +-  python3, '-c', 'import markdown; print(markdown.__version__)'
> +-).stdout().strip()
> +-docs_python_deps = get_option('docs').require(markdown_version.version_compare('>=3.2'),

Maybe 

```suggestion
-markdown_version = run_command(
-  python3, '-c', 'import markdown; print(markdown.__version__)'
-).stdout().strip()
-docs_python_deps = get_option('docs').require(markdown_version.version_compare('>=3.2'),
+docs_python_deps = get_option('docs').require(true,
```

will be simpler.
