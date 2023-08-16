From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"docutils:_0.19_=E2=86=92_0.20.1"?=
Date: Wed, 16 Aug 2023 11:09:56 +0000
Message-ID: <249446.c1680407137@nixpkgs.nixlore.dev>
In-Reply-To: <249446@nixpkgs.nixlore.dev>
References: <249446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249446#issuecomment-1680407137
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, it's both an application and a library, and you're using the application part. Then it would be possible to update only the application. It's currently defined as:

```
docutils = with python3Packages; toPythonApplication docutils;
```

so it's possible to stop reusing the `docutils` library and write a separate derivation for the application.
