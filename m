From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Wed, 17 Nov 2021 18:40:37 +0000
Message-ID: <146084.c971865114@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-971865114
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Approach & implementation seem reasonable, however the test is currently failing for me (on your branch):
>
> ```
> client # qemu-system-x86_64: usb-mtp: file monitoring init failed: File monitoring not available on this platform
> client # 10+0 records in
> client # 10+0 records out
> client # 10485760 bytes (10 MB, 10 MiB) copied, 0.181539 s, 57.8 MB/s
> client # ls: cannot access '/run/user/0/gvfs/*/testFile10M': No such file or directory
> client: output:
> cleanup
> kill machine (pid 6)
> client # qemu-system-x86_64: terminating on signal 15 from pid 4 (/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3)
> (0.01 seconds)
> Traceback (most recent call last):
>   File "/nix/store/6w9rwx6y58r9i3jfh8lq7fi6gdbq59bg-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1334, in <module>
>     driver.run_tests()
>   File "/nix/store/6w9rwx6y58r9i3jfh8lq7fi6gdbq59bg-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1210, in run_tests
>     self.test_script()
>   File "/nix/store/6w9rwx6y58r9i3jfh8lq7fi6gdbq59bg-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1206, in test_script
>     exec(self.tests, symbols, None)
>   File "<string>", line 4, in <module>
>   File "/nix/store/6w9rwx6y58r9i3jfh8lq7fi6gdbq59bg-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 640, in succeed
>     raise Exception(
> Exception: command `/nix/store/822ngckji6dyy597fy10b7wxvv8yysc3-gvfsTest.sh >&2` failed (exit code 2)
> error: build of '/nix/store/nqwag7rjm8r3mn6smzfa7gs22p1fk54w-vm-test-run-mtp.drv' on 'ssh-ng://builder-ng' failed: error: builder for '/nix/store/nqwag7rjm8r3mn6smzfa7gs22p1fk54w-vm-test-run-mtp.drv' failed with exit code 1
> error: builder for '/nix/store/nqwag7rjm8r3mn6smzfa7gs22p1fk54w-vm-test-run-mtp.drv' failed with exit code 1
> ```
>
> @ofborg test mtp

Yes, it fails because MTP functionality is broken in NixOS thanks to some regression, which is why I made this test. The breakage is expected. It will not break if you cherry-pick this commit into nixos-21.05.
