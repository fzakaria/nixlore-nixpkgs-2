From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 17:49:22 +0000
Message-ID: <122800.c840723994@nixpkgs.nixlore.dev>
In-Reply-To: <122800@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#issuecomment-840723994
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it might still come up with the tests, but I don’t think the examples should be built by default.

The decision of whether to build the examples and the tests is implicitly controlled by
```
if (CMAKE_CURRENT_SOURCE_DIR STREQUAL CMAKE_SOURCE_DIR)
    set(CXXOPTS_STANDALONE_PROJECT ON)
endif()
```

If dontUseCmakeBuildDir is triggering that, that may be why the error started occurring, and the alt dir suggestion might avoid it. Though I agree that patching would be the best solution if it doesn’t break ydotool; it would be preferable to use the more succinct syntax and have the unit tests run on all platforms.
