From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.{onnxconverter-common,skl2onnx}: unpin protobuf
Date: Thu, 28 Sep 2023 12:35:05 +0000
Message-ID: <256603.c1739073231@nixpkgs.nixlore.dev>
In-Reply-To: <256603@nixpkgs.nixlore.dev>
References: <256603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256603#issuecomment-1739073231
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are errors similar to the following when building these two packages.
```
...
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
Found duplicated packages in closure for dependency 'protobuf':
  protobuf 3.20.3 (/nix/store/ybla5hcf1m869cph7c31ydfq1mi7himv-python3.10-protobuf-3.20.3/lib/python3.10/site-packages)
  protobuf 4.24.3 (/nix/store/dr704mj25b1m8xxjkz340jik4grs763g-python3.10-protobuf-4.24.3/lib/python3.10/site-packages)
...
```
It turns out that they both depend on onnx which depend on protobuf (not protobuf3).
