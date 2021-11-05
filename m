From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix unsafe concatenation of $LD_LIBRARY_PATH, round 2
Date: Fri, 05 Nov 2021 00:40:09 +0000
Message-ID: <144671.c961540825@nixpkgs.nixlore.dev>
In-Reply-To: <144671@nixpkgs.nixlore.dev>
References: <144671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144671#issuecomment-961540825
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`addToSearchPath` has a few differences that made me less confident in using it as a drop-in replacement:

* It’s only available at build time and not at runtime.
* It only adds to the end of the path.
* It checks that the argument is an existing directory, so you can’t use it to, e.g., add many directories at once.
* It’s an undocumented helper function in `setup.sh`, so I’m not sure if it was intended to be a public interface.

If someone wants to work on adding more uses of `addToSearchPath` or something like it, I’m not opposed, but that should probably be another PR.
