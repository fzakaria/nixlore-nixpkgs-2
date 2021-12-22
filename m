From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 22 Dec 2021 09:31:43 +0000
Message-ID: <149731.c999425186@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#issuecomment-999425186
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin yes, fixed, thanks. I used a generator that kept a reference to a stream that was closed before the actual use of the generator.

A this stage I am quite confident that we are reaching the end of WIP. nix-review manages to build everything, except for some rare cases like discordchatexporter-cli which fails now because I am more eager at finding the interpreter file. It did not fail before because the package contains no path to fix. I kept the failure as I think we should not litter the code with autoPatchelfHooks. That is also why I added a warning when nothing was patched. I would like to make it an error, but there are surprisingly quite a few packages that use autoPatchelfHook with nothing to patch. I think most of these use cases are invalid, but there are some valid corner cases.
