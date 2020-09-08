From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailcatcher Ruby gem with native extension broken on macOS
Date: Tue, 08 Sep 2020 17:22:58 +0000
Message-ID: <96908.c689023975@nixpkgs.nixlore.dev>
In-Reply-To: <96908@nixpkgs.nixlore.dev>
References: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908#issuecomment-689023975
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl is this the information you are looking for?

Yes, this is exactly what I wanted. Thank you.

> Can you tell what is happening? Is my local toolchain so old that it still works (by accident) with the native eventmachine code?

The original bug is caused by overlap between `bind` from BSD sockets API and `std::bind` from that standard library. Without looking closely, I can't tell why exactly it occurs. I can tell you that, generally, our toolchain does differ from the Apple one, ours is using the stock open-source clang, Apple one may contain some workarounds for compatibility with GCC.

Regardless of the reasons for the issue, unless this is a common occurrence (which, to my best knowledge, it is not), we don't want to try to fix our toolchain, but patch mailcatcher to use a newer eventmachine or patch eventmachine before it is being build as a part of `mailcatcher` derivation.
