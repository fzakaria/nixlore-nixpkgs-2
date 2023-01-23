From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Mon, 23 Jan 2023 22:45:56 +0000
Message-ID: <209374.c1401110634@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1401110634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mind giving a pointer to this?

openssh a while ago, also currently git. If we want to deliver security updates faster we cannot wrap everything that might be required into a program. 

Generally the more we wrap, the more rebuilds will be triggered unless we move the wrapping to an extra build steps or indicate required binaries in another way that does not trigger a rebuild.

> Is there an thread tracking this? I would be keen to follow along.

I don't know the exact title of and couldn't find it.

> Personal curiosity, but should we be using binary wrappers wherever possible today?

Yes because eg. on macos a script interpreter must be a binary and cannot be a shellscript. Also they are slightly faster.
