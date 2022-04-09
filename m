From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sip: ./fix-manylinux-version.patch powerpc64le->ppc64le
Date: Sat, 09 Apr 2022 21:12:21 +0000
Message-ID: <168053.patch.4d2405609a82@nixpkgs.nixlore.dev>
In-Reply-To: <168053@nixpkgs.nixlore.dev>
References: <168053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168053/commits/4d2405609a82e9293866ba490a7756cff1ac8601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade of python3Packages.sip from 6.1.1 -> 6.5.0 in 2c9237 broke
many dependent packages (notably, PyQt5) on most non-x86_64 platforms.
This was reported in #163589 and fixed in #165992 at 0bcbce26.

However the fix is not quite complete; Python seems to have several
competing naming schemes for platforms (none of which aligns with the
standard gcc/autoconf platform tuples).  The `py_platform` identifier
for 64-bit PowerPC machines is "powerpc64le", but the `wheel` tag for
these machines uses the identifier `ppc64le`.  Since the code in
`sipbuild/project.py` branches based on one but updates the other, we
need a rosetta stone here.  Let's update ./fix-manylinux-version.patch
from 0bcbce26 to add it.

Tested on powerpc64le-linux Raptor Computing Systems Talos II.
---
 .../python-modules/sip/fix-manylinux-version.patch            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sip/fix-manylinux-version.patch b/pkgs/development/python-modules/sip/fix-manylinux-version.patch
index 4b8e99ae8e47..6788b57a5ffc 100644
--- a/pkgs/development/python-modules/sip/fix-manylinux-version.patch
+++ b/pkgs/development/python-modules/sip/fix-manylinux-version.patch
@@ -1,11 +1,13 @@
 diff --git a/sipbuild/project.py b/sipbuild/project.py
 --- a/sipbuild/project.py
 +++ b/sipbuild/project.py
-@@ -336,13 +336,13 @@ class Project(AbstractProject, Configurable):
+@@ -336,13 +336,15 @@ class Project(AbstractProject, Configurable):
              # We expect a two part tag so leave anything else unchanged.
              parts = platform_tag.split('-')
              if len(parts) == 2:
 -                if self.minimum_glibc_version > (2, 17):
++                if parts[1] == "powerpc64le":
++                    parts[1] = "ppc64le"
 +                if self.minimum_glibc_version > (2, 17) or parts[1] not in {"x86_64", "i686", "aarch64", "armv7l", "ppc64", "ppc64le", "s390x"}:
                      # PEP 600.
                      parts[0] = 'manylinux'
