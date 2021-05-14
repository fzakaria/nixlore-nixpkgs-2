From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Fri, 14 May 2021 01:52:55 +0000
Message-ID: <122800.c840941555@nixpkgs.nixlore.dev>
In-Reply-To: <122800@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#issuecomment-840941555
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change will allow cxxopts to build on macOS using the current rev pinned in master:

```
-  cmakeFlags = lib.optional enableUnicodeHelp [ "-DCXXOPTS_USE_UNICODE_HELP=TRUE" ];
+  cmakeFlags = [ "-DCXXOPTS_BUILD_EXAMPLES=OFF" ]
+    ++ lib.optional enableUnicodeHelp "-DCXXOPTS_USE_UNICODE_HELP=TRUE"
+    # Due to -Wsuggest-override, remove when cxxopts is updated
+    ++ lib.optional stdenv.isDarwin "-DCXXOPTS_ENABLE_WARNINGS=OFF";
```

The crucial line being:
```
++ lib.optional stdenv.isDarwin "-DCXXOPTS_ENABLE_WARNINGS=OFF";
```

Turning off building the examples should be unnecessary, but I think I should have done this the first time and it eliminates 'example' from being unnecessarily generated or included in other package's dependencies.

I did look into trying to set CMAKE_CXX_FLAGS or CXXFLAGS manually to all the flags that cxxopts would have set in the current version sans the suggest-override flag that the current version of clang in nix doesn't support, but I couldn't figure out the proper syntax or find a working example.

Obviously it's not great, but since it will continue to build on other platforms with warnings enabled and I don't expect there to be many platform differences, and since upstream maintainers are really responsible for the sort of warnings it would generate, I think it's better than breaking it on macOS.

But I agree the ideal would be to update it to include the patch. I bumped it myself locally and it built fine, so if ydotool can do that, I would favor bumping the version to switching off the warnings.
