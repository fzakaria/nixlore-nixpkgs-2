From: "bitonic" <bitonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica stuck on initialization
Date: Fri, 10 Sep 2021 20:34:10 +0000
Message-ID: <135068.c917194623@nixpkgs.nixlore.dev>
In-Reply-To: <135068@nixpkgs.nixlore.dev>
References: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068#issuecomment-917194623
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept running into issues and noticed that the `java` bundled binary wasn't being patched correctly. I tried to use the auto patch elf hook, but it was incredibly slow and I needed to tweak it a bit. So I ended up redoing it in Python. Here's the gist: https://gist.github.com/bitonic/75db0139605839706b346ca7f43ef308 . Now things work smoothly for me, although I haven't checked the activation phase.

Some libraries are still missing but they don't seem to impede working with Mathematica.

CC  @herberteuler
