From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Thu, 10 Jun 2021 00:47:10 +0000
Message-ID: <125427.c858196270@nixpkgs.nixlore.dev>
In-Reply-To: <125427@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#issuecomment-858196270
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either add each package independently or gather them within a “scope” (defined using `newScope`).
> 
> Many of the `propagatedBuildInputs` are too generous (e.g., I think that `reason` should never be propagated).
> 
> IMO, things would be clearer if `shared` were a function (rather than plain old data).

I have altered the structure of packages. Let me know what you think.

Regarding the `propagatedBuildInputs` I'm having a bit of trouble to know/check which packages should be propagated or not. Most dependencies I don't have a sample child application to test for lack of propagation. The application I'm trying to port, Esy, is still broken and a long way to go. If you know of any resource that better clarifies this I'd appreciate. Thanks.

I'd like to suggest that packages that are known to never be propagated, there should be some test for it. It'd put less burden on you. And having a list of it documented somewhere would be also nice.
Also a test for minimalOCamlVersion, to error too. I'm guilty of this too many times already.
