From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sbcl:_pull_darwin_fix_pending_upstream_inclusio?= =?utf-8?q?n_for_-fno-common_tool=E2=80=A6?=
Date: Wed, 20 Jul 2022 07:21:08 +0000
Message-ID: <179934.c1189920683@nixpkgs.nixlore.dev>
In-Reply-To: <179934@nixpkgs.nixlore.dev>
References: <179934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179934#issuecomment-1189920683
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like there are 2 issues:

2.1.9, needs the same fix:

> duplicate symbol '_static_code_space_free_pointer' in:

Initially I skipped it for patch application conflict, assumed unaffected.

> duplicate symbol '_os_vm_page_size' in:

Something newer.

I'll try to deal with it today. Worst case we can sprinkle a few more `NIX_CFLAGS_COMPILE = "-fcommon"` for older versions. Looks like sbcl_2_2 builds fine.
