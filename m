From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `ModuleBuildTiny` to `perlPackages.HTTPDaemon` regressed the cross-compilation of aarch64 iso
Date: Thu, 21 Jul 2022 10:10:47 +0000
Message-ID: <182287.c1191301066@nixpkgs.nixlore.dev>
In-Reply-To: <182287@nixpkgs.nixlore.dev>
References: <182287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182287#issuecomment-1191301066
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems caused by HTTP::Daemon now requiring Module::Build::Tiny, which pulls inn IO. Which is a recurring problem with cross building perl.

Quick fix ideas:

a) Bump LWP to 6.67 where HTTP::Daemon is only required for tests and not runtime.

or:

b) Backport security fixes to the previous version that does not require Module::Build::Tiny.
