From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeOverridable: Preserve function arguments
Date: Tue, 17 Aug 2021 11:00:37 +0000
Message-ID: <134272.c900198125@nixpkgs.nixlore.dev>
In-Reply-To: <134272@nixpkgs.nixlore.dev>
References: <134272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134272#issuecomment-900198125
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you need reflection in this case. The overrides can be a function, receiving the original args. Could you try this?

```diff
-    })) {
-      browserName = "firefox";
-      pname = "firefox-bin";
-      desktopName = "Firefox";
-    };
+    })) (origArgs: {
+      ${if origArgs?browserName then "browserName" else "applicationName"} = "firefox";
+      pname = "firefox-bin";
+      desktopName = "Firefox";
+    });
```

I'd like to avoid the performance penalty of this PR.
