From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Sun, 03 Jan 2021 02:16:20 +0000
Message-ID: <108276.c753557214@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-753557214
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens If this is the only issue you can probably patch it like this:

```
diff --git a/input/build.rs b/input/build.rs
index a267b65..c5a35df 100644
--- a/input/build.rs
+++ b/input/build.rs
@@ -15,7 +15,7 @@ fn main() {
     // TODO: pkg-config
     let bindings = Builder::default()
         .header("glue/glue.h")
-        .clang_arg("-I/usr/include/libevdev-1.0/")
+        .clang_arg("-I@LIBEVDEV@")
         .parse_callbacks(Box::new(CargoCallbacks))
         .generate()
         .unwrap();
```

And during `preInstall` phrase you can use `substituteInPlace` or `sed` to substitute `@LIBDEV@` with `$libevdev`. Should work.
