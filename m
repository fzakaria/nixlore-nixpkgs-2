From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeShellScript rejects valid scripts that use extglob
Date: Wed, 09 Jun 2021 18:37:30 +0000
Message-ID: <126344.c857963257@nixpkgs.nixlore.dev>
In-Reply-To: <126344@nixpkgs.nixlore.dev>
References: <126344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126344#issuecomment-857963257
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason changing the interface came to mind, is that the problem is that you need to parametrize over another thing. 
Overrides are another way to do this, but then the thing you want to parametrize should be reasonably accessible.

The arguments to `writeTextFile` are basically the right thing, we just need to be able to use them.

I don't know enough about internals to judge whether wrapping it in `makeOverridable` makes sense, but there doesn't seem to be a `.override` hanging off the result, so it wouldn't shadow anything. I think it could make sense to make `writeTextFile` overridable since that's the lynchpin and a lot of things are just wrappers around that.

Then, if I'm thinking about this correctly, you could override the `checkPhase` argument in an appropriate way.
