From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make meta.position point to the right location
Date: Sun, 14 Nov 2021 09:12:39 +0000
Message-ID: <114647.c968253045@nixpkgs.nixlore.dev>
In-Reply-To: <114647@nixpkgs.nixlore.dev>
References: <114647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114647#issuecomment-968253045
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You could set the `pos` argument to `mkDerivation` explicitly, making the intent clear and not relying on undocumented circumstances for the position to be passed along correctly.
> 
> Would like to keep the places where we call `unsafeGetAttrPos` to a minimum, personally.

I understand that sentiment, but `unsafe` is an exaggeration. It is only called `unsafe` because it can't guarantee that it gets a good value for _any arbitrary_ attribute. This is nothing new. Avoiding it where it should be used doesn't make the code more robust or more readable. I suppose what you could do is factor the `unsafeGetAttrPos` logic in `mkDerivation` into a function and call that instead of calling `unsafeGetAttrPos` yourself.
