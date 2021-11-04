From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Thu, 04 Nov 2021 11:35:51 +0000
Message-ID: <144216.c960692879@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-960692879
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of using .source, .text could be used

This would require that the final text can be generated at evaluation time and this is how `lib.generators` operates. While possible for JSON and some simple formats, this isn't always convenient, because we don't get to use remarshal for example. It also precludes validation using other existing tools.

So while it is a valid thing to do, it doesn't make much sense for `formats`, which is separate from `lib.generators` for these reasons.

`lib.generators` does have a reason to exist besides continuity, which is for working with configuration that contains secrets in tools that can work with values without writing them to the store, such as NixOps and `nix-instantiate --read-only`.
