From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Fri, 27 Nov 2020 23:23:57 +0000
Message-ID: <105098.c735010068@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-735010068
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I'm not too fond of the structure used (a list) to store those entries.

Agreed - I think we can do better here, I just wasn't sure enough on how to begin. In fact, the current implementation wouldn't necessarily solve my original issue ;) Note the proposed `orderOf` in #97392 might be applicable here. But until that is merged, the suggestion above seems reasonable.

My only question is how we should assign orderings to our default values - should we leave a gap (say 100) between each default entry? Or should we group them into blocks with the same priority? Perhaps certain rules should generally move together, and a more tree-like structure is called for (see `include` and `submodule` thoughts below)?

Regarding structuring the attributes as `{ auth = ...; session = ...; ... }` with one key per module type - this seems reasonable, as long as the different module types are independent (i.e. `auth` rules can't interfere with `password` rules and vice versa) - I think they are, but this is not spelled out anywhere in the PAM guides.

I also plan to improve support for `include` and `submodule` rules. It might be interesting to explore a more tree-like organization, but I'm not enough of an expert with PAM to see if this would have any advantages at a glance?
