From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl fails to cross-compile from macOS
Date: Wed, 24 Feb 2021 11:55:01 +0000
Message-ID: <113985.c785024419@nixpkgs.nixlore.dev>
In-Reply-To: <113985@nixpkgs.nixlore.dev>
References: <113985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113985#issuecomment-785024419
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is a case-insensitive filesystem problem. To cross compile perl nixpkgs uses the [arsv/perl-cross](https://github.com/arsv/perl-cross). This project has a `configure`, which collides with the `Configure` from the perl distribution. I ran into this working on #105026. As a workaround, I renamed `perl-cross-${version}/configure` to `configure.cross` before merging into the working directory.
