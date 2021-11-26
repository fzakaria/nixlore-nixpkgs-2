From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Fri, 26 Nov 2021 16:57:44 +0000
Message-ID: <147077.c980143598@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-980143598
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it shouldn't be the same, we'd want to sort `[ "a" "b" ]` *after* `[ "a" "b" "c" ]` (it'd be an easy change to to the nix version though by just flipping the booleans in the first two checks). that way you could run through the sorted list start to finish without further processing and still get the same order of applications you've specified for updateManyAttrPaths, but still have an easy optimization route of finding the end of operations to the current subtree with binary search (while nestedList generation is a linear time operation).

not sure how much difference it'd make in practice, we haven't benchmarked anything. making it more easily understandable does seem like it'd be very helpful though, your documentation makes it look like quite a monster right now :sweat_smile:
