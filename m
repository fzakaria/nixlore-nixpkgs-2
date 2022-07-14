From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pubnub: 6.3.3 -> 6.4.0
Date: Thu, 14 Jul 2022 01:23:20 +0000
Message-ID: <181402.r1038145888@nixpkgs.nixlore.dev>
In-Reply-To: <181402@nixpkgs.nixlore.dev>
References: <181402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181402#pullrequestreview-1038145888
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 181402` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant-component-tests.august
- python310Packages.pubnubsub-handler
- python39Packages.pubnubsub-handler

  4 packages built:

- python310Packages.pubnub
- python310Packages.yalexs
- python39Packages.pubnub
- python39Packages.yalexs

modules fail with:
```
Check whether the following modules can be imported: pubnubsubhandler
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/hjwdfamsr1i4hgw41ldbj062icdyshvw-python3-3.10.5/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/qpdgqvmr4qsz9znbab7adksii03mdvhq-python3.10-pubnubsub-handler-1.0.9/lib/python3.10/site-packages/pubnubsubhandler.py", line 10, in <module>
    from pubnub.pubnub import PubNub
  File "/nix/store/41fs18w98410mc59jkk2vq4dwlqhlr81-python3.10-pubnub-6.4.0/lib/python3.10/site-packages/pubnub/pubnub.py", line 18, in <module>
    from .pubnub_core import PubNubCore
  File "/nix/store/41fs18w98410mc59jkk2vq4dwlqhlr81-python3.10-pubnub-6.4.0/lib/python3.10/site-packages/pubnub/pubnub_core.py", line 3, in <module>
    from pubnub.endpoints.entities.membership.add_memberships import AddSpaceMembers, AddUserSpaces
ModuleNotFoundError: No module named 'pubnub.endpoints.entities'
```
