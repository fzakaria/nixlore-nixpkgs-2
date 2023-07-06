From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 06 Jul 2023 12:45:37 +0000
Message-ID: <177272.c1623618684@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1623618684
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> `typeCheck`

I see now that it throws away the thunk that has the error. It only returns `eval.success` where `eval` is a `tryEval` result.
I guess the reason to use `tryEval` in the first place is to report multiple errors at once, but that seems over-engineered and it means that you don't get to report the original message. You'll get much better errors when you remove `tryEval`, but only one at a time.
That doesn't mean one package at a time though, if you use a Nix command that keeps going after traversing attributes with errors. I think you'd use `nix-env` to drive the check, as it knows how to traverse Nixpkgs correctly. I don't know if it can keep going, but that's definitely something we could make it do. For instance Hydra and Hercules CI already work this way (using libexpr, not the CLI).

> introducing an assertions system there

Maybe this is redundant considering `typeCheck` can be improved, but it's worth mentioning that we can reuse what we have:

- https://github.com/NixOS/nixpkgs/pull/207187
