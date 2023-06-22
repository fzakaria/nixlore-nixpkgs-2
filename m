From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Thu, 22 Jun 2023 10:50:58 +0000
Message-ID: <238990.c1602428096@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1602428096
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Python 3.11 issue on macOS, these lines look suspicious:

https://github.com/NixOS/nixpkgs/blob/13c9bc70606f9544ed21501cf1d5384c1731b77c/pkgs/development/interpreters/python/cpython/default.nix#L269-L271

The patch is only applied on Python 3.{9,10}, and it basically disables detection, if I'm not mistaken:

https://github.com/NixOS/nixpkgs/blob/13c9bc70606f9544ed21501cf1d5384c1731b77c/pkgs/development/interpreters/python/cpython/3.9/darwin-tcl-tk.patch#L9-L12
