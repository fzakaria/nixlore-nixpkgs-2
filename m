From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit cannot handle some tags that look like hashes anymore
Date: Sun, 14 Mar 2021 19:16:02 +0000
Message-ID: <116307.c798963157@nixpkgs.nixlore.dev>
In-Reply-To: <116307@nixpkgs.nixlore.dev>
References: <116307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116307#issuecomment-798963157
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can offer two more possible solutions:
- Merge `rev` and `hash` parameters into one
  - Something like `rev_from_hash` would always be attempted, but might just return the original value if no matching hash is found
  - `git fetch` would need to fail safely if given a hash as the last argument
- Add a separate `tag` (and possibly `head`, for branches) parameter to `fetchgit`
  - This might be a painful change
  - It seems unlikely(?) that anyone wants to treat tags, hashes, and branches interchangeably when fetching sources

Also, #115145 might be a case where `checkout_hash` _should_ handle a tag `rev` but doesn't. I agree that for just this case, adding support for the tag object type would be a hack.
