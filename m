From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub splashImage w/o filename ext could fail nicer
Date: Tue, 08 Mar 2022 15:50:53 +0000
Message-ID: <163187.c1061925764@nixpkgs.nixlore.dev>
In-Reply-To: <163187@nixpkgs.nixlore.dev>
References: <163187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163187#issuecomment-1061925764
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm your observations and agree with the issue.

Instead of failing with a Perl runtime issue, it should be detected that the image has no extension, and report something like:

> The splashImage filename must contain an extension.

Or better yet, *don't* require an extension, and detect the actual module needed in any other way, e.g. `file` to sniff out the image type.
