From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps: enable parallel build
Date: Thu, 27 Jan 2022 18:07:33 +0000
Message-ID: <156976.c1023503701@nixpkgs.nixlore.dev>
In-Reply-To: <156976@nixpkgs.nixlore.dev>
References: <156976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156976#issuecomment-1023503701
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you apply something like below locally I'd expect it to help in reproducing the failure:

```diff
--- a/lwe/Makefile
+++ b/lwe/Makefile
@@ ?,? ?,?
 wireless.h:
+    sleep 10
     cp $(WEXT_HEADER) wireless.h
 ```
