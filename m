From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx: hardcode full path to <version>
Date: Tue, 01 Feb 2022 06:34:40 +0000
Message-ID: <155489.c1026519848@nixpkgs.nixlore.dev>
In-Reply-To: <155489@nixpkgs.nixlore.dev>
References: <155489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155489#issuecomment-1026519848
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, the `-I` flag is by design allowed to override the system includes, so a change to the cc-wrapper would break that behaviour for all the libcxx includes, unless we move the <version> to different path.

In ideal situation, upstream or us could patch all the software to not conflict with this <version> include from C++20, and it might just happen over time if we just leave things as is. But then folks will be getting the compilation errors, and those kind of look weird.

Also, I wonder why we don't see this with libstdc++ yet.
