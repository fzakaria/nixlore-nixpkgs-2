From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Wed, 19 Oct 2022 22:15:59 +0000
Message-ID: <196804.c1284629046@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1284629046
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other function `buildLayeredImage` has a `fakeRootCommands` that can be used to set all file attributes that go directly into an image layer tarball. That does not need kvm. If automatic separation into layers is ok for you, you may be able to use that function instead.
Otherwise, https://github.com/NixOS/nixpkgs/pull/122608 or some other refactoring is needed to achieve a similar effect.
