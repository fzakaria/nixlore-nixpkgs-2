From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 02 Feb 2022 14:26:26 +0000
Message-ID: <122420.c1027993128@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1027993128
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LionsAd trying to understand the v3 patch's changes here, so apologies for the probably obvious question. Earlier in this thread (https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846419294) the change TO telldir was made, which you then changed back for v3 to get the tests to pass, and which you're saying sidesteps the mutated V9fsFidState shared resource issue.

1) Does this re-create the issue that @mroi and @Tarik02 were trying to address before?
2) Can you restate for me why having v9fs_co_telldir next to v9fs_co_seekdir means that we don't have to deal with the mutated pointer? If this really does solve the issue I want to make the best case I can to upstream to avoid another back and forth and to reduce the burden on them to walk me through all of their issues with our patch so far, so that we can get this merged in a more expedited manner.
