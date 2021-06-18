From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc transition: add useful lua filter for pandoc
Date: Fri, 18 Jun 2021 19:11:39 +0000
Message-ID: <127394.patch.b0b860c5a6e8@nixpkgs.nixlore.dev>
In-Reply-To: <127394@nixpkgs.nixlore.dev>
References: <127394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127394/commits/b0b860c5a6e8bbc352eac7cf2bf5ee15749744d8
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/link-filter.lua | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 nixos/doc/link-filter.lua

diff --git a/nixos/doc/link-filter.lua b/nixos/doc/link-filter.lua
new file mode 100644
index 000000000000..890f880a0eb9
--- /dev/null
+++ b/nixos/doc/link-filter.lua
@@ -0,0 +1,10 @@
+function Link(elem)
+  if #elem.content == 1 and elem.content[1].tag == 'Str' and elem.content[1].text == '???' then
+    -- Pandoc’s DocBook reader uses ??? for the link text when it cannot find xref target.
+    -- That can happen when the target is located in another file.
+    -- We support automatic cross-references as links with empty text so let’s make use of them.
+    elem.content[1].text = ''
+
+    return elem
+  end
+end
