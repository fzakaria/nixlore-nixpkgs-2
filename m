From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 13:02:52 +0000
Message-ID: <189318.rc961657070@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961502799@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961502799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961657070
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -179,6 +181,8 @@ Use `configure.packages` instead.
>  
>  - memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2. It is now the upstream version from https://www.memtest.org/, as coreboot's fork is no longer available.
>  
> +- Option descriptions, examples, and defaults writting in DocBook are now deprecated and will generate informational messages during the documentation build. Using CommonMark is preferred and will become the default in 23.05.

as far as we can tell there will be no way for us to do this transition that will not cause pains in third-party tools, waiting longer will only make them worse (cf python 2). anything that wants to support both can either go the trivial route with a `let mdDoc = lib.mdDoc or lib.id; in` prefix and using documentation that works with both renderers, or it can have two texts and switch between them based on `pkgs.version`. considering how much things change between releases it doesn't seem unreasonable to expect third-party things to *add* support quickly, while actually *removing* support for old docbook is a lot less pressing as long as the gates work. maybe we should instead add something to the docs system that reliably tells whether the underlying docs format is docbook or markdown?

(we also can't make any meaningful improvements to rendering of the options chapter/manpage before docbook is fully disallowed. can't find a way to insert raw roff sequences into a docbook manpage build or raw html into a docbook html build, which would leave us with rendering each docbook option individually and parsing the generated output to insert into what we'd render from markdown directly. :slightly_frowning_face:)
