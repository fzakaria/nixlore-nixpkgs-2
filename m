From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Mon, 15 May 2023 20:51:48 +0000
Message-ID: <232075.c1548557323@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1548557323
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes at least `ccache` ICE:
```
ccache> /build/source/src/Logging.hpp:33:7: internal compiler error: Segmentation fault
ccache>    33 |       Logging::log(std::string_view(message_));                                \
ccache>       |       ^~~~~~~
```

Tracked by https://gcc.gnu.org/PR109241
