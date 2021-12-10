From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tree-sitter packages don't work
Date: Fri, 10 Dec 2021 10:25:27 +0000
Message-ID: <108089.c990818719@nixpkgs.nixlore.dev>
In-Reply-To: <108089@nixpkgs.nixlore.dev>
References: <108089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108089#issuecomment-990818719
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all. I'm still working on fixing this due to me needing tree-sitter for my emacs setup and wanting to understand nix more.

Here's the work so far: https://github.com/pimeys/nixpkgs/commit/e4b945e450ea7f3f1db070434175dfa5564ca784

It now compiles the rust module correctly, and uses the linking strategy from @SebastienWae for the languages. It still tries to download files from github, so I either don't link the files to the correct location, or I should patch a method to prevent the download process.

I think the best solution would be to use the grammars already available in the monorepo the same way as `nvim-treesitter` does. My first try with them was with `allGrammars`, but some of them won't work together with the emacs library due to licensing issues. And I also got myself to the download problem, but I think this is not due to files not being the pre-compiled ones from github, but again about some linking issues.

If somebody wants to try this out and give me feedback, I'm all ears. I will probably spend some Christmas holiday spare time to make the PR happen. It is very close already.
