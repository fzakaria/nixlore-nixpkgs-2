From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix chicken packages 5.chicken eggs darwin
Date: Wed, 12 Apr 2023 09:17:12 +0000
Message-ID: <225811.c1504941308@nixpkgs.nixlore.dev>
In-Reply-To: <225811@nixpkgs.nixlore.dev>
References: <225811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225811#issuecomment-1504941308
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you pointer how to solve this ? Many package have the same kind of error.

I have seen this before and I think it is because the package is pinning a specific version of an egg and we are always using the latest version. You could add `-force` to the `chicken-install` call but I have seen other packages break because of this. If you find some packages that build with that flag we could enable it optionally.

Can we rebase this on #225775 once that is merged because there are a lot of darwin mark-as-broken in there.
