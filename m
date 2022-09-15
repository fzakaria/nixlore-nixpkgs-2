From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm musl changes
Date: Thu, 15 Sep 2022 19:45:32 +0000
Message-ID: <191372.c1248536768@nixpkgs.nixlore.dev>
In-Reply-To: <191372@nixpkgs.nixlore.dev>
References: <191372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191372#issuecomment-1248536768
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this change also leads to a derivation change of llvmPackages_14.lld and thus a few rebuilds:

```
+  LDFLAGS = lib.optionalString stdenv.hostPlatform.isMusl "-Wl,-z,stack-size=2097152";
```

When the optionalString condition does to match, it produces a `LDFLAGS="";`, which is not the same as not having the attribute.
