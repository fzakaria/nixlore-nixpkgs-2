From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 03 Mar 2022 15:21:49 +0000
Message-ID: <157056.c1058150348@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1058150348
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think extending the library is just a weird idea in general. It's confusing and bad for UX, because it means that you can't count on a function `lib.foo` to actually be part of the standard library. Indeed, you can't really have any expectations about `lib`, since any overlay can make arbitrary changes to it. By contrast, if I'm hacking on a Rust project, I can count on a symbol `std::foo` to be something from the standard library and to be documented in the corresponding Rust crate.

What exactly is the problem with putting one's own functions in `my-lib` or whatever, instead of globally injecting it into `lib`?
