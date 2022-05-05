From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 05 May 2022 09:47:23 +0000
Message-ID: <119942.c1118367542@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1118367542
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> Allowing _any_ input to `mkDerivation` to depend on the _output_ of `mkDerivation` is very unstructured.

Otoh, this keeps the number of scopes lower.

> Really, we need to have a large conversation about refactoring Nixpkgs to be less rediculous, and stuff like this is but a bandaid in lieu of that conversation.

Sounds good. What format would you suggest?

@FRidh 

> do you think there is a substantial increase by using the cycle here?

By adding the `finalAttrs` parameter in the "base" `mkDerivation` call, there's only the extra overhead of an extra `let` binding and an extra function application. This is insignificant and barely worth optimizing in the first place. I'd be surprised if the cost of using `finalAttrs` everywhere would exceed 1%.

> this change has a large impact as many will want to adopt it,

Normally this isn't a consideration, but I agree that it shouldn't affect reviewers especially, yet it does.
I'll put a reminder in the PR description.

# :rotating_light: Please prioritize reviews and fixes for the release!
