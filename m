From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poweralertd: init at 0.1.0
Date: Sun, 04 Apr 2021 15:56:03 +0000
Message-ID: <105165.c813056401@nixpkgs.nixlore.dev>
In-Reply-To: <105165@nixpkgs.nixlore.dev>
References: <105165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105165#issuecomment-813056401
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the hash and used `fetchFromSourcehut`.

For the record, note that the package does not cross-compile because of (at least) a broken `meson.build`.
I did not had the time to fix all issues for now.
The patch should be submitted upstream anyway.
```diff
diff --git c/meson.build i/meson.build
index 6a7cb74..d2075aa 100644
--- c/meson.build
+++ i/meson.build
@@ -49,10 +49,11 @@ executable(
 	install: true,
 )
 
-scdoc = dependency('scdoc', required: get_option('man-pages'), version: '>= 1.9.7')
+scdoc = dependency('scdoc', required: get_option('man-pages'), version: '>= 1.9.7', native: true)
 
 if scdoc.found()
-	sh = find_program('sh')
+	scdoc_prog = find_program(scdoc.get_pkgconfig_variable('scdoc'), native: true)
+	sh = find_program('sh', native: true)
 
 	man_pages = ['poweralertd.1.scd']
 
@@ -68,7 +69,7 @@ if scdoc.found()
 			input: src,
 			output: output,
 			command: [
-				sh, '-c', '@0@ < @INPUT@ > @1@'.format(scdoc.get_pkgconfig_variable('scdoc'), output)
+				sh, '-c', '@0@ < @INPUT@ > @1@'.format(scdoc_prog.path(), output)
 			],
 			install: true,
 			install_dir: '@0@/man@1@'.format(mandir, section)
```
