From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 22:00:35 +0000
Message-ID: <210112.c1379540617@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379540617
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I provided additional context in #208412, particularly in option 2. glibc seems to need to [dynamically load](https://github.com/search?q=repo%3Abminor%2Fglibc%20__libc_unwind_link_get&type=code) it in support of pthreads.

To me the crime is not that there is a `libgcc_s.so` in glibc (as keeping a copy in glibc is a convenient way to make sure glibc always has it and avoid increasing everybody's closure size by referencing GCC's libraries), but that it is currently the wrong version. I'm excited by all the work around cleaning up the bootstrap sequence and maybe the hack can be removed long-term, but I don't want to focus on it unless it helps upgrade GCC. The failure mode is particularly egregious too, with random programs randomly aborting under certain circumstances.
