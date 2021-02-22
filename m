From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Mon, 22 Feb 2021 12:26:59 +0000
Message-ID: <107933.c783338676@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-783338676
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't have problems building with rdoc, but if you still do, I'll update the PR with `HOME=$TMPDIR`.

This is still a problem on darwin. The difference seems to be in rdoc's error handling on this line: 

https://github.com/ruby/rdoc/blob/d23594ecd781ee1c79ef284eebfdfa2a0fde218a/lib/rdoc.rb#L139

On linux, attempting to create `$HOME` throws `Errno::EACCES` but on darwin this throws `Errno::EROFS`. rdoc ignores the former and propagates the latter, resulting in build failure on darwin.
