From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: support fscrypt login protectors
Date: Fri, 11 Nov 2022 00:59:04 +0000
Message-ID: <199587.c1311096519@nixpkgs.nixlore.dev>
In-Reply-To: <199587@nixpkgs.nixlore.dev>
References: <199587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199587#issuecomment-1311096519
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test appears to fail:
```
(finished: waiting for unit default.target, in 8.49 seconds)
subtest: Enable fscrypt on filesystem
machine: must succeed: tune2fs -O encrypt /dev/vda
(finished: must succeed: tune2fs -O encrypt /dev/vda, in 0.03 seconds)
machine: must succeed: fscrypt setup --quiet --force --time=1ms
(finished: must succeed: fscrypt setup --quiet --force --time=1ms, in 0.06 seconds)
(finished: subtest: Enable fscrypt on filesystem, in 0.09 seconds)
subtest: Set up alice with an fscrypt-enabled home directory
machine: must succeed: (echo foobar; echo foobar) | passwd alice
machine # New password: Retype new password: [    8.248691] passwd[913]: pam_unix(passwd:chauthtok): password changed for alice
machine # passwd: password updated successfully
(finished: must succeed: (echo foobar; echo foobar) | passwd alice, in 0.04 seconds)
machine: must succeed: chown -R alice.users ~alice
machine # chown: warning: '.' should be ':': ‘alice.users’
(finished: must succeed: chown -R alice.users ~alice, in 0.02 seconds)
machine: must succeed: echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice
machine # [    8.281616] fscrypt[924]: pam_warn(fscrypt:auth): function=[pam_sm_authenticate] flags=0x1 service=[fscrypt] terminal=[<unknown>] user=[alice] ruser=[<unknown>] rhost=[<unknown>]
machine # [ERROR] fscrypt encrypt: incorrect login passphrase
machine: output:
IMPORTANT: Before continuing, ensure you have properly set up your system for
           login protectors.  See
           https://github.com/google/fscrypt#setting-up-for-login-protectors

Enter login passphrase for alice:
Test "Set up alice with an fscrypt-enabled home directory" failed with error: "command `echo foobar | fscrypt encrypt --skip-unlock --source=pam_passphrase --user=alice /home/alice` failed (exit code 1)"
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/bin/python3.10)
(finished: cleanup, in 0.03 seconds)
```
