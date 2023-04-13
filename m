From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Thu, 13 Apr 2023 08:47:51 +0000
Message-ID: <225963.c1506586531@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1506586531
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, a lot of people were relying on the fact that `autoPatchelfHook` could automatically find all of the gcc libraries, and if all of a sudden it can't, they complain (which is understandable).

The mechanism that `autoPatchelfHook` uses to find all the other gcc libraries (like `libstdc++` and so on) is kind of funky... some magic file called `nix-support/orig-libc`.  I think all it takes is adding one additional line to that file.
