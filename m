From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell crashes on login
Date: Sun, 28 May 2023 18:37:00 +0000
Message-ID: <234265.c1566224964@nixpkgs.nixlore.dev>
In-Reply-To: <234265@nixpkgs.nixlore.dev>
References: <234265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234265#issuecomment-1566224964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No straightforward way, will require something like https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510488966 (including the valgrind patch for debug symbols).

Weird thing that the backtrace is different from the previous one. And that the crash is only triggered by [cleanup code](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/4b79eec45aba4755b4fb1be1b530552ac6e245cd/src/main.c#L674), which means the shell termination must have been caused by something that happened earlier.
