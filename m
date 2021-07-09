From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Fri, 09 Jul 2021 17:16:31 +0000
Message-ID: <129491.c877335965@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-877335965
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have pushed a new version which I believe addresses all the feedback, and am locally re-running `nixpkgs-review pr 129491`, will post the results of that when available, but I believe Hugin is now fixed based on a source build.

Regarding the Python story, it turns out it's pretty goofy; it isn't bindings at all, but rather just a handful of uninstalled files that make up a ctypes wrapper:

```
$ find result/ | grep py
result/share/flann/python
result/share/flann/python/setup.py
result/share/flann/python/pyflann
result/share/flann/python/pyflann/index.py
result/share/flann/python/pyflann/__init__.py
result/share/flann/python/pyflann/exceptions.py
result/share/flann/python/pyflann/flann_ctypes.py
```

So I've left this is in for now, but it won't be much use to anyone unless the packaging is further updated to actually `python3 setup.py install` these.
