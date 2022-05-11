From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 22:16:16 +0000
Message-ID: <172583.c1124344656@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124344656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would pretty much amount to reimplementing wordexp in nixpkgs...

Yeah, I also think so.

I am not completely against of implementing some type of build time check to avoid having issues during runtime. Like I said, this will be especially good to have when we do mass migrations (like the one in `wrapGAppsHook`).

However, I think for the initial version we can ignore the build checks because we will probably migrate a few packages that we will migrate by hand and we will actually test them manually. This should be already be useful. And them once we have a good idea what we want, we can create a better way to validate.

Otherwise, I think we will bikeshed how to create a proper way to check during builds and will not get anywhere :sweat_smile:.
