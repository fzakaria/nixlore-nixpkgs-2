From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add apikeyFile option
Date: Mon, 02 Nov 2020 14:37:40 +0000
Message-ID: <102376.c720510772@nixpkgs.nixlore.dev>
In-Reply-To: <102376@nixpkgs.nixlore.dev>
References: <102376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102376#issuecomment-720510772
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing that it would break backwards compatibility

That was my point... :smile: We should inform users that they are leaking sensitive data on their systems and push them as hard as we can to stop. The user who for some reason wishes to continue to push secrets into the nix store is still able to do so with something like:
```
services.cfdyndns.apikey = pkgs.writeText "insecure-file-this-is-a-bad-idea.txt" "i-cant-stress-enough-this-is-a-really-bad-idea";
```

Deprecated options can use `mkRemovedOptionModule` to let the user know that the insecure option was removed and they should migrate to the secure option.

---
This is merely **my personal** opinion, though. This PR as is is a great addition and I would merge it as is if you are absolutely convinced we must continue to provide the `apikey` option for now. Let me know and I can hit merge :+1:
