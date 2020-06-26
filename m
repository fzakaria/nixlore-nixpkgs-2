From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang fails to build a shared library with atomics on linux
Date: Fri, 26 Jun 2020 08:56:09 +0000
Message-ID: <91285.c650069686@nixpkgs.nixlore.dev>
In-Reply-To: <91285@nixpkgs.nixlore.dev>
References: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285#issuecomment-650069686
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to correct myself: Adding `-mcx16` to the compile flags makes both emit the call to the right instructions directly.

The problem still persists if `std::atomic` is used with a larger type, which might happen in generic code.
