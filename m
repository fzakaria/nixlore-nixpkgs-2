From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Mon, 06 Dec 2021 16:40:18 +0000
Message-ID: <124556.c986949696@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-986949696
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regardless of how the tests look in the end, i think we should have as a minimum requirement that somewhere in the tests, we compile the output at least with `-Wall -Wpedantic -Werror` and add `-fsanitize=address -fsanitize=undefined` and run the wrappers to see if any sanitizer triggers.

the sanitizer can be instructed to ignore memory leaks using

```
export ASAN_OPTIONS=detect_leaks=0
```
