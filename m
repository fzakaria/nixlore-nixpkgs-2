From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: Refactor install process with autoPatchelfHook
Date: Wed, 19 Jan 2022 17:43:06 +0000
Message-ID: <154295.c1016709958@nixpkgs.nixlore.dev>
In-Reply-To: <154295@nixpkgs.nixlore.dev>
References: <154295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154295#issuecomment-1016709958
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I was a bit overloaded recently. I am okay with the changes.
However, I have an additional idea to discuss. I tried to add a group of automated tests through `nixosTests` during the verification process. Unfortunately, the attempt failed because an activated Mathematica was needed to execute scripts. Without activation, the execution of commands like `math -script some-script.m` always fails with "No valid password found."
Considering that you will adjust the derivation further, and we will also definitely have other updates in the future, I think it is worthy to curare a test suite of some form here, even if it can only be used by an activated installation. Personally, I have done such things several times. We may need to standardize it, albeit it will not be integrated into NixOS's automated process.
What do you think?
