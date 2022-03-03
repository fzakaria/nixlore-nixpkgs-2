From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python310Packages.treq: 21.5.0 -> 22.1.0
Date: Thu, 03 Mar 2022 14:15:54 +0000
Message-ID: <162631.c1058084823@nixpkgs.nixlore.dev>
In-Reply-To: <162631@nixpkgs.nixlore.dev>
References: <162631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162631#issuecomment-1058084823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `python3Packages.klein` @exarkun
```
klein.test.test_form
  TestForms
    test_cookieWithToken ...                                             [FAIL]
```
```
[FAIL]
Traceback (most recent call last):
  File "/nix/store/jq6cv7aaqs4zygddddvcx2aklahyyjx1-python3.9-klein-21.8.0/lib/python3.9/site-packages/klein/test/test_form.py", line 763, in test_cookieWithToken
    self.assertEqual(to.calls, [("hello", 1234)])
  File "/nix/store/dv9mv0fmmhkbxczqflhcq6ifvkcvyr72-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/trial/_synctest.py", line 424, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/cgxc3jz7idrb1wnb2lard9rvcx6aw2si-python3-3.9.6/lib/python3.9/unittest/case.py", line 831, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/cgxc3jz7idrb1wnb2lard9rvcx6aw2si-python3-3.9.6/lib/python3.9/unittest/case.py", line 1037, in assertListEqual
    self.assertSequenceEqual(list1, list2, msg, seq_type=list)
  File "/nix/store/cgxc3jz7idrb1wnb2lard9rvcx6aw2si-python3-3.9.6/lib/python3.9/unittest/case.py", line 1019, in assertSequenceEqual
    self.fail(msg)
twisted.trial.unittest.FailTest: Lists differ: [] != [('hello', 1234)]

Second list contains 1 additional elements.
First extra element 0:
('hello', 1234)

- []
+ [('hello', 1234)]

klein.test.test_form.TestForms.test_cookieWithToken
```
  2 packages failed to build:

- python38Packages.klein
- python39Packages.klein

  16 packages built:

- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- gnome-keysign
- magic-wormhole (python39Packages.magic-wormhole)
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.magic-wormhole
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.treq
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.treq
- tahoe-lafs
