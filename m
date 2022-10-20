From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] abseil-cpp: lock in provided vocabulary type
Date: Thu, 20 Oct 2022 07:31:12 +0000
Message-ID: <196718.c1285072822@nixpkgs.nixlore.dev>
In-Reply-To: <196718@nixpkgs.nixlore.dev>
References: <196718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196718#issuecomment-1285072822
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Abseil supports multiple C++ standards versions, and downstream packages have conflicting requirements on this version. The fact that you needed to patch one is proof. There’s no reason to suspect we won’t need more such patches in the future if we try to deviate from upstream in this way.

1. All of that is correct. But how do we solve the cases when different instantiations of the same abseil release are present in a package closure?
2. The or-tools patch will be needed as long as we use the compatibility implementation of `string_view`.
    Basically every option we have comes with a drawback:
    * `ABSL_OPTION_USE_STD_STRING_VIEW = 2`: We allow setting `cxxStandard` and have multiple conflicting instances of abseil in `nixpkgs`, and packages that pull in multiple versions of abseil may break in unpredictable ways.
    * `ABSL_OPTION_USE_STD_STRING_VIEW = 1`: You are restricted to C++17 and later when using abseil in nixpkgs. (This is what Debain, Fedora, and Arch do)
    * `ABSL_OPTION_USE_STD_STRING_VIEW = 0`: We have to patch packages that use `string_view` in ways that are not supported by the compatibility implementation.

   To me the options with `0` and `1` seem acceptable, I chose `0` because I assumed it would cause fewer issues.

> If the goal is to prevent shared library conflicts at runtime, then we should allow `cxxStandard` to vary as long as static = true.

This is still an issue with static linking, thankfully it should fail when linking a shared object or executable and not at runtime.

**Edit**: Corrected option values.
