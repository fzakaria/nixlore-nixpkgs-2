From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 19 Feb 2021 01:48:51 +0000
Message-ID: <105026.c781757463@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-781757463
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `openbsm` (which is an input for `darwin.system_cmds`) doesn't build with the latest changes:

```
Undefined symbols for architecture arm64:
  "_au_close", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_open", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_strtopol", referenced from:
      _auditd_set_policy in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_au_to_path", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_to_return32", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_to_subject32_ex", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_to_text", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_au_write", referenced from:
      _auditd_gen_record in auditd_lib.o
  "_audit_get_cond", referenced from:
      _audit_quick_stop in auditd_lib.o
  "_audit_get_qctrl", referenced from:
      _auditd_set_minfree in auditd_lib.o
      _auditd_read_dirs in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_audit_set_class", referenced from:
      _auditd_set_evcmap in auditd_lib.o
  "_audit_set_cond", referenced from:
      _audit_quick_stop in auditd_lib.o
  "_audit_set_fsize", referenced from:
      _auditd_set_fsize in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_audit_set_kaudit", referenced from:
      _auditd_set_host in auditd_lib.o
  "_audit_set_kmask", referenced from:
      _auditd_set_namask in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_audit_set_policy", referenced from:
      _auditd_set_policy in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_audit_set_qctrl", referenced from:
      _auditd_set_minfree in auditd_lib.o
      _auditd_read_dirs in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_endac", referenced from:
      _auditd_read_dirs in auditd_lib.o
  "_endauevent", referenced from:
      _auditd_set_evcmap in auditd_lib.o
  "_getacdir", referenced from:
      _auditd_read_dirs in auditd_lib.o
  "_getacexpire", referenced from:
      _auditd_expire_trails in auditd_lib.o
  "_getacfilesz", referenced from:
      _auditd_set_fsize in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_getachost", referenced from:
      _auditd_set_host in auditd_lib.o
  "_getacmin", referenced from:
      _auditd_set_minfree in auditd_lib.o
      _auditd_read_dirs in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_getacna", referenced from:
      _auditd_set_namask in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_getacpol", referenced from:
      _auditd_set_policy in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_getauditflagsbin", referenced from:
      _auditd_set_namask in auditd_lib.o
      _audit_quick_start in auditd_lib.o
  "_getauevent_r", referenced from:
      _auditd_set_evcmap in auditd_lib.o
  "_setauevent", referenced from:
      _auditd_set_evcmap in auditd_lib.o
ld: symbol(s) not found for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:261: libauditd.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-openbsm-1.1.drv-2/source/libauditd'
make: *** [Makefile:270: all-recursive] Error 1
```
