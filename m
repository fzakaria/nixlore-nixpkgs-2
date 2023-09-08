From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpython: init at 0.19.0
Date: Fri, 08 Sep 2023 05:50:30 +0000
Message-ID: <247989.c1711113640@nixpkgs.nixlore.dev>
In-Reply-To: <247989@nixpkgs.nixlore.dev>
References: <247989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247989#issuecomment-1711113640
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine but doesn't work.
```fish
results/lpython/bin/lpython test.py 
semantic error: Could not find the module 'lpython'. If an import path is available, please use the `-I` option to specify it
 --> test.py:1:1
  |
1 | from lpython import i32
  | ^^^^^^^^^^^^^^^^^^^^^^^
```
This issue is tracked in https://github.com/lcompilers/lpython/issues/2312.

Using the module also doesn't work:
```fish
PYTHONPATH="$(lpython --get-rtl-dir)/lpython" python -c "import lpython"
```
https://github.com/lcompilers/lpython/issues/2265
