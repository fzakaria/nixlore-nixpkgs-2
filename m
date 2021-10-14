From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.slugid: init 2.0.0
Date: Thu, 14 Oct 2021 06:31:16 +0000
Message-ID: <141409.c943015317@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409#issuecomment-943015317
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cos why not ...

cos the [slugid](https://github.com/taskcluster/slugid.py/blob/main/slugid/slugid.py) "library" has only 20 lines of code, which can be reduced to 16 lines

(the current `default.nix` has 28 lines)

```py
# Licensed under the Mozilla Public Licence 2.0.
# https://www.mozilla.org/en-US/MPL/2.0

import sys, uuid, base64

def _ascii(s):
    if sys.version_info.major != 2 and isinstance(s, bytes):
        return s.decode('ascii')
    return s

def encode(uuid_):
    return _ascii(base64.urlsafe_b64encode(uuid_.bytes)[:-2])

def decode(slug):
    return uuid.UUID(bytes=base64.urlsafe_b64decode(_ascii(slug) + '=='))

def v4():
    return encode(uuid.uuid4())

def nice():
    s = v4()
    if s[0] == '-' or s[0] == '_':
      s[0] = 'f'
    return s
```
