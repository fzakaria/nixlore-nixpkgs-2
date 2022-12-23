From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Fri, 23 Dec 2022 21:02:23 +0000
Message-ID: <207227.c1364332844@nixpkgs.nixlore.dev>
In-Reply-To: <207227@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#issuecomment-1364332844
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that would be nice. Not sure how well that will work though, because the module system types (`lib.types`) are not just types but also merging of values. So e.g. `types.str` and `types.lines` accept the same values, but they get merged in a different way. Also keep in mind that the module system doesn't really use functions, which is part of the point of it. This is in contrast to the `lib` functions, which are pretty much entirely functions. So the types would look fairly differently even if consistent.

Ideally of course we'd be using something like the module system for the `lib` functions as well, and the rest of Nix too, but maybe that's a bit ambitious for now :stuck_out_tongue:.
