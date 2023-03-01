From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 01 Mar 2023 20:39:32 +0000
Message-ID: <218870.c1450814556@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1450814556
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Left to discuss:

- [x] Flags is an array of strings

- [x] patches = [] defaults to empty anyway
       Yes, patches are empty by default, but it also appears in `args` which is merged into the final attrset. We want to `applyPatches` manually and set it to an empty list "afterwards"
 
- [x] checksummed vs latest
      ~I would leave it as it is. It seems good enough. It's documented in `lisp.section.md`~
      I implemented auto fetching if the latest quicklip distribution
  
- [x] Finish "Adding a new lisp" section
