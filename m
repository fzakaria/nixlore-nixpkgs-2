From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Sun, 31 Oct 2021 04:05:41 +0000
Message-ID: <143834.c955633075@nixpkgs.nixlore.dev>
In-Reply-To: <143834@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#issuecomment-955633075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was the musl patch breaking this. And while that can be trivially fixed using

```patch
--- a/test/polkit/meson.build
+++ b/test/polkit/meson.build
@@ -14,6 +14,7 @@ foreach test_unit: test_units
   exe = executable(
     test_unit,
     test_unit + '.c',
+    include_directories: top_inc,
     dependencies: libpolkit_gobject_dep,
     c_args: c_flags,
   )
```

It also breaks the tests so something is probably wrong with it cc @yu-re-ka
