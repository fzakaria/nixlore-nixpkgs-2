From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.16 -> 5.17
Date: Tue, 22 Mar 2022 08:37:56 +0000
Message-ID: <165224.c1074881971@nixpkgs.nixlore.dev>
In-Reply-To: <165224@nixpkgs.nixlore.dev>
References: <165224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165224#issuecomment-1074881971
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes needed:

- [x] audit:
  * [x] upstream: https://github.com/linux-audit/audit-userspace/issues/252
  * [x] nixpkgs: https://github.com/NixOS/nixpkgs/pull/165413
- [x] systemd: 
  * [x] upstream: https://github.com/systemd/systemd/pull/22312 (part of `250.4` release)
  * [x] nixpkgs: https://github.com/NixOS/nixpkgs/pull/165411

`audit` failure:
```
audit_wrap.c: In function '_wrap_audit_rule_data_buf_set':
audit_wrap.c:5001:17: error: cast specifies array type
 5001 |     arg1->buf = (char [])(char *)memcpy(malloc((size)*sizeof(char)), (const char *)(arg2), sizeof(char)*(size));
      |                 ^
```

`systemd` failure:

```
       > src/basic/meson.build:389:8: ERROR: Problem encountered: found unknown filesystem(s) defined in kernel headers:
       >
       > Filesystem found in kernel header but not in filesystems-gperf.gperf: CIFS_SUPER_MAGIC
       > Filesystem found in kernel header but not in filesystems-gperf.gperf: SMB2_SUPER_MAGIC
```
