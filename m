From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gpgme.dev`: output of `gpgme-config --version` contains "-unknown" suffix.
Date: Fri, 17 Jun 2022 11:47:08 +0000
Message-ID: <177864.c1158792053@nixpkgs.nixlore.dev>
In-Reply-To: <177864@nixpkgs.nixlore.dev>
References: <177864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177864#issuecomment-1158792053
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch:

```````patch
diff --git a/autogen.sh b/autogen.sh
index 9b361581..d5cccd2a 100755
--- a/autogen.sh
+++ b/autogen.sh
@@ -266,7 +266,7 @@ if [ "$myhost" = "find-version" ]; then
     else
       ingit=no
       beta=yes
-      tmp="-unknown"
+      tmp=""
       rev="0000000"
       rvd="0"
     fi
```````
