From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.django-haystack
Date: Fri, 21 Apr 2023 05:59:55 +0000
Message-ID: <227395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227395
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While attempting to update the machine that's running my Mailman server, the package `python310Packages.django-haystack` failed to build. The build seems to work fine at first -- it even runs the test suite successfully --, but then it hangs forever trying to shut down the test environment:

~~~
[...]
haystack/signals.py                                    34     34     0%
haystack/templatetags/__init__.py                       0      0   100%
haystack/templatetags/highlight.py                     63      3    95%
haystack/templatetags/more_like_this.py                58     48    17%
haystack/utils/__init__.py                             34     14    59%
haystack/utils/app_loading.py                          22     12    45%
haystack/utils/geo.py                                  30     23    23%
haystack/utils/highlighting.py                         93     11    88%
haystack/utils/loading.py                             201     58    71%
haystack/utils/log.py                                  14      7    50%
haystack/views.py                                     113      4    96%
-----------------------------------------------------------------------
TOTAL                                                4090   1531    63%
----------------------------------------------------------------------
Ran 432 tests in 8.653s

OK (SKIP=15)
[INFO/MainProcess] process shutting down
~~~

At this point, the build never finishes. I've reproduced this issues on three different machines with the current `nixos-unstable`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227395
