From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 10 Aug 2025 15:58:44 +0000
Message-ID: <239198.c3172733506@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3172733506
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this package is (understandably) just too complex to just do what I had in mind. To get things forward, I significantly reduced the scope for now. This time, the **compression is not happening in the package**, which would allow Hydra to do the work for all users, **but in the nixos module**. This makes the code almost trivial and users can just enable compression without having to do any overrides.

This version has no problem with people modifying the underlying package because it is the last step before finalizing the webroot. Either the original or the modified package will be compressed if the option is enabled. If not, no compression is done.
This cannot break any changes on the package, as it is "wrapped" by `compressDrvWeb` in a later step.

Now we can discuss:
- Whether to enable this by default.
- Whether to add a release note.
- Whether and how to modify the parameters to `compressDrvWeb` to include/exclude filetypes, directories or compressors.

And for some assurance:
@ofborg test nextcloud

---

When someone else tries to push the compression to a point earlier in the chain, they have to cope with above mentioned problems.

Some additional notes:
- Would it make sense to add the nextcloud nixos tests to the nixos module's `passthru.tests` (so ofborg will run them on any change here)?
