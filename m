From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: 0.2.7 -> 0.2.8
Date: Sun, 24 Sep 2023 12:17:26 +0000
Message-ID: <257020.c1732558031@nixpkgs.nixlore.dev>
In-Reply-To: <257020@nixpkgs.nixlore.dev>
References: <257020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257020#issuecomment-1732558031
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on darwin with this patch:
```diff
--- a/tools/srp_shared.c
+++ b/tools/srp_shared.c
@@ -173,7 +173,11 @@ void user_verifier_lookup(char * username,
 	if (stat(srpfile, &buf) != 0)
 		return;
 
+#if defined(__APPLE__)
+	*generation = (buf.st_mtimespec.tv_sec << 32) | buf.st_mtimespec.tv_nsec;
+#else
 	*generation = (buf.st_mtim.tv_sec << 32) | buf.st_mtim.tv_nsec;
+#endif
 #endif
 
 	if (!lookup_data || !hashversion)
```
