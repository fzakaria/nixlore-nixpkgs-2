From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_make-symlinks-relative:_fix_no_such_file_or_dir?= =?utf-8?q?ectory_if_output_is_cr=E2=80=A6?=
Date: Fri, 09 Dec 2022 06:57:43 +0000
Message-ID: <204692.c1343927618@nixpkgs.nixlore.dev>
In-Reply-To: <204692@nixpkgs.nixlore.dev>
References: <204692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204692#issuecomment-1343927618
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added a test for the hook

```
$ nix build -f . "tests.hooks"
this derivation will be built:
  /nix/store/askavvq9j724816kv9j5dkncp7c4z0p3-test-make-symlinks-relative.drv
building '/nix/store/askavvq9j724816kv9j5dkncp7c4z0p3-test-make-symlinks-relative.drv'...
test-make-symlinks-relative> symlink before patching: /nix/store/agabiwibxpvkfl4aa3ilp7v1mimxi744-test-make-symlinks-relative/bar/foo
test-make-symlinks-relative> rewriting symlink /nix/store/agabiwibxpvkfl4aa3ilp7v1mimxi744-test-make-symlinks-relative/baz/foo to be relative to /nix/store/agabiwibxpvkfl4aa3ilp7v1mimxi744-test-make-symlinks-relative
test-make-symlinks-relative> symlink after patching: ../bar/foo
test-make-symlinks-relative> symlink isn't broken
test-make-symlinks-relative> absolute symlink was made relative
```
