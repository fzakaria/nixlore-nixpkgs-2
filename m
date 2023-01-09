From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgbackup: 1.2.2 -> 1.2.3
Date: Mon, 09 Jan 2023 04:17:19 +0000
Message-ID: <207631.c1375088829@nixpkgs.nixlore.dev>
In-Reply-To: <207631@nixpkgs.nixlore.dev>
References: <207631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207631#issuecomment-1375088829
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct fix would be:

```diff
--- a/src/borg/testsuite/hashindex.py
+++ b/src/borg/testsuite/hashindex.py
@@ -199,6 +199,7 @@ def test_size_on_disk_accurate(self):
         with tempfile.NamedTemporaryFile() as file:
             idx.write(file)
+            file.flush()
             size = os.path.getsize(file.fileno())
         assert idx.size() == size
 
```
