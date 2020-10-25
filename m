From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: remove bufsize=1 from Popen calls
Date: Sun, 25 Oct 2020 15:36:52 +0000
Message-ID: <101538.c716167241@nixpkgs.nixlore.dev>
In-Reply-To: <101538@nixpkgs.nixlore.dev>
References: <101538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101538#issuecomment-716167241
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # error: The option `virtualisation.qemu' does not exist. Definition values:
machine # - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/testing/test-instrumentation.nix':
machine #     {
machine #       consoles = [ ];
machine #       package = {
acme # [    7.972112] systemd[1]: Starting Rebuild Journal Catalog...
machine #         _type = "override";
machine #         content = <derivation /nix/store/q72h2cdcb9zjgiay5gdgzwddjkbjr7xq-qemu-host-cpu-only-for-vm-tests-5.1.0.drv>;
machine #     ...
machine # (use '--show-trace' to show detailed location information)
acme # [    7.976564] systemd[1]: Starting Update UTMP about System Boot/Shutdown...
webserver # [    7.915537] py3bq0l0ph88jak56zjk02gvbyqnjq8y-audit-disable[603]: No rules
machine: output:
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
error:
Traceback (most recent call last):
  File "/nix/store/k9kdg525z6dcwqixvb5zxzw4nnayc0rv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 899, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 50, in <module>
  File "/nix/store/k9kdg525z6dcwqixvb5zxzw4nnayc0rv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `nixos-install < /dev/null >&2` failed (exit code 1)
```
Okay, I think this may have been caused by https://github.com/NixOS/nixpkgs/commit/bc2188b083dfbbe749a221023e2960b60d4c8951 actually.
