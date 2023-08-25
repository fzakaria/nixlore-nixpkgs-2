From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Fri, 25 Aug 2023 21:41:24 +0000
Message-ID: <244426.c1693965187@nixpkgs.nixlore.dev>
In-Reply-To: <244426@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#issuecomment-1693965187
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Updated OP, but will repost changes:)

- bump to `2088-august-2023-rc1` tag
- enable on x86_64 & aarch64 Darwin (can only test x86_64-darwin myself though)
  - I run into https://github.com/OpenXRay/xray-16/issues/1224 when using Clang, so need to force GCC stdenv.
    Based on the reports in that ticket also being on Ubuntu & FreeBSD w/ Clang, just hardcoding `gccStdenv` in general for now.
  - GCC build throw `runtime error: locale::facet::_S_create_c_locale name not valid` on startup, which is related to some locale interplay between GCC and Darwin AFAIU?
    Worked around by forcing `LC_ALL=C` in the wrapper, which at least lets it launch for now.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/311035f6-3f03-47dc-938b-23dc8f042cfb)
