From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throw vs assert in packages
Date: Sun, 16 Jan 2022 22:04:52 +0000
Message-ID: <154292.c1013961339@nixpkgs.nixlore.dev>
In-Reply-To: <154292@nixpkgs.nixlore.dev>
References: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1013961339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, using `||` here is a cute trick, can we package that up into a function? Maybe even change `assertMsg` to use that?

As said, this has been my plan for quite some while.

> I wouldn't rename throwIfNot to assertMsg, because the function itself has nothing to do with assert, making it a confusing name.

They are different things as well and changing `assertMsg` to return a function makes little sense, as it would break existing code.

> These are subtly different and I believe that the latter is better because it the prior will not fire until the last application, which may not occur.

How so? The assert would be evaluated before the first application, if I understanding it correctly. In any case I think this is a very slim benefit and I'm still a bit concerned creating such a foreign “DSL” type thing (see https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1012515441).
