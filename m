From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 18:07:40 +0000
Message-ID: <111223.c770423876@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770423876
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run the test [interactively](https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests-interactively) and ran into a different problem:
```pytb
>>> start_all()
…
>>> test_script()
…
machine # [  382.137683] reboot: Power down
(7.06 seconds)
(8.23 seconds)
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/lbn2xnibdcvpgkpbrkdh2vlf1ap6930v-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 888, in test_script
    exec(os.environ["testScript"])
  File "<string>", line 69, in <module>
  File "<string>", line 18, in create_machine_named
NameError: name 'default_flags' is not defined

name 'default_flags' is not defined

>>>
```
Further investigation shows this Python shell to be severely broken:
```pytb
>>> a = 1

>>> def f():
...     return a

>>> f()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "<stdin>", line 2, in f
NameError: name 'a' is not defined

name 'a' is not defined
```
This seems to be caused by prompt-toolkit/ptpython#279.
