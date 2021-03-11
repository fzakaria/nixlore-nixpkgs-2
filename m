From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual/writing-nixos-tests: document how to disable Black silently
Date: Thu, 11 Mar 2021 16:41:09 +0000
Message-ID: <115879.c796874510@nixpkgs.nixlore.dev>
In-Reply-To: <115879@nixpkgs.nixlore.dev>
References: <115879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115879#issuecomment-796874510
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 `# fmt: on` does reactivate it past that point.  Although it's the end of the file and it's not strictly needed for Black to be satisfied, I included it to work around an issue I mentioned [here](https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687634086) where if you leave it off, Black will still complain about extra newlines at the end of the file.  You get those if you interpolate a `''` string at the end of `testScript`.  For the tests I've written (not in Nixpkgs), I hit that 100% of the time because I have a used a wrapper function to do that.  `"# fmt: off\n${testScript}"` would work instead but it's not as ergonomic.

_(edited to add missing quote)_
