From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: w32api fails to build on mingwW64
Date: Wed, 22 May 2024 21:35:51 +0000
Message-ID: <91983.c2125794026@nixpkgs.nixlore.dev>
In-Reply-To: <91983@nixpkgs.nixlore.dev>
References: <91983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91983#issuecomment-2125794026
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error still occurs:

![image](https://github.com/NixOS/nixpkgs/assets/618853/8796be82-1179-4991-8364-56b5d3624ae7)

Some of the comments here (https://sourceforge.net/p/mingw-w64/mailman/mingw-w64-public/thread/3DE53C2EEF994912A9A9D3CC8B7D7C58@Panda/) suggest that the incorrect headers are being used, that is, headers from the mingw32 project are being used, but headers from the mingw64 project should be used instead.

This does seem to be the case:

1. https://github.com/NixOS/nixpkgs/blob/c0eebfae00825c88f6adabe9d6c38faffdf92751/pkgs/os-specific/windows/w32api/default.nix#L8
2. https://github.com/NixOS/nixpkgs/blob/c0eebfae00825c88f6adabe9d6c38faffdf92751/pkgs/os-specific/windows/mingw-w64/default.nix#L15

Try using:

1. https://github.com/NixOS/nixpkgs/blob/c0eebfae00825c88f6adabe9d6c38faffdf92751/pkgs/os-specific/windows/default.nix#L31 (https://github.com/mingw-w64/mingw-w64/tree/master/mingw-w64-headers)

@gustavderdrache @veprbl This issue can be closed, because `windows.w32api` is not intended to be built with mingw64. Use the `windows.mingw_w64_headers` instead.
