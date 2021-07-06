From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 37, 38, 39: Tensorflow broken
Date: Tue, 06 Jul 2021 18:23:07 +0000
Message-ID: <128829.c874983924@nixpkgs.nixlore.dev>
In-Reply-To: <128829@nixpkgs.nixlore.dev>
References: <128829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128829#issuecomment-874983924
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be possible to get any version of Tensorflow (including 2.5) working with nixpkgs without downgrading `pkgs.python(37,38,39).pkgs.numpy` to 1.19 (from 1.20): https://github.com/tensorflow/tensorflow/issues/47691. Other libraries that depend on numpy 1.20 might break as a result.

Python doesn't allow importing 2 different libraries with the same name. So it makes little sense to provide `pkgs.python.pkgs.numpy_1_19` in addition to `pkgs.python.pkgs.numpy_1_20`, since this will break any environment that depends on both versions. You lose the ability to compose Python packages in a sane way.

A workaround for being able to import the same library twice might be to patch numpy 1.19 and rename it to something like numpy_1_19.
```py
import numpy_1_19 as np
```

Tensorflow would also need to be patched to import numpy_1_19 instead of numpy.

Whether this patching could be done/automated in a sane way is a different question.
