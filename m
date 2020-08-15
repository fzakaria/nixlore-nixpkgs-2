From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.qiskit-aer fails if you have too many cores
Date: Sat, 15 Aug 2020 19:23:48 +0000
Message-ID: <95527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite expects you to have 64 or less cores. Fails with my 3990X's 128

```
>           self.assertEqual(threads, target)
E           AssertionError: {'experiments': 1, 'shots': 1, 'state_update': 64, 'total': 64} != {'experiments': 1, 'shots': 1, 'state_update': 128, 'total': 128}
E           - {'experiments': 1, 'shots': 1, 'state_update': 64, 'total': 64}
E           ?                                                ^^           ^^
E
E           + {'experiments': 1, 'shots': 1, 'state_update': 128, 'total': 128}
E           ?                                                ^^^           ^^^

```

cc @drewrisinger 

Full gist: https://gist.github.com/jonringer/a86a889f2684ee64bb95732f0b065126

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95527
