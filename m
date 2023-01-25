From: "MCJack123" <MCJack123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Wed, 25 Jan 2023 02:53:23 +0000
Message-ID: <208549.c1403026486@nixpkgs.nixlore.dev>
In-Reply-To: <208549@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#issuecomment-1403026486
X-GitHub-Login: MCJack123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dev here. It looks like the aarch64 toolchain used here is too old, but not reporting as such? A defect in C++17 makes `std::filesystem::path` not have a hash class, which I fix with the following code:
```c++
// for old compilers (see C++ LWG 3657)
// NOTE: The libc++ check will *definitely* fail in the future! Check this once libc++ resolve the issue.
// NOTE: No idea if this MSVC check is correct - if you have issues, just update to the latest VS2022.
#if (defined(__GLIBCXX__) && __GLIBCXX__ < 20220426) || (defined(_LIBCPP_VERSION) /*&& _LIBCPP_VERSION < 16000*/) || (defined(_MSC_FULL_VER) && _MSC_FULL_VER < 193200000)
template<> struct std::hash<path_t> {size_t operator()(const path_t& path) const noexcept {return fs::hash_value(path);}};
#endif
```
It appears to not be hitting that version check for whatever reason. It works on everything else I've tested, so I'm not sure what's tripping it up in this specific instance. Maybe the version I put in is incorrect? ...though that's the date of the commit that fixed the defect.

------

Also, I advise against merging it at this point - I'm planning on releasing an update this week, so to avoid another PR, this one should be updated once I release the new version.

------

> During that same chat with the upstream maintainer, he found that CraftOS-PC needs MSVC to compile on aarch64

This isn't true - I was talking about something else with someone else in the same channel. Disregard this.
