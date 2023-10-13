From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Fri, 13 Oct 2023 18:44:45 +0000
Message-ID: <260580.c1762028715@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#issuecomment-1762028715
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Viber builds fine, but always crashes with a coredump. I'm not yet sure how to fix it but I've left some comments on improving the `tslib` package.

Viber uses Qt6's Multimedia & WebEngine which can be very stateful. They `dlopen` stuff and can crash depending on environment variables being present. I did NOT test this on a NixOS system yet, only on standalone running Manjaro but I will do this within the weekend. It could very well `dlopen` different libraries on NixOS. I suggest running the unwrapped binary with `ltrace -f -e 'dlsym' -e 'dlopen'` for debugging this. Running `gdb` on the binary` and getting a backtrace can also help spot the issue if within a Qt6 library (can be somewhat easily be traced from source). I will do these myself tomorrow, just noting in case anyone else is also interested.
