From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sat, 19 Aug 2023 09:43:42 +0000
Message-ID: <248768.c1684906581@nixpkgs.nixlore.dev>
In-Reply-To: <248768@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768#issuecomment-1684906581
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately this further complicates the upcoming format containers, but I can definitely see this being useful for some people (imho every document should specify the paper size explicitly, but different people have different workflows...)
> 
> What are your ideas on how to proceed with the format containers?

Good question, and the motivation for `paperSize` is in fact to make format containers more reliable. In TeX Live, a format must be rebuilt when:
- one of its core dependencies (`fmttriggers`) is updated: we don't need to think about this, because Nix enforces this by construction
- hyphenation patterns have changed (updated, added, removed); tlpdb specifies which language file is relevant (language.dat/def/dat.lua, or user config for context)
- the default paper size changes

I have a rough implementation of format containers that simply calls `texlive.combine` with a private argument `_buildFormatsFor`. If it contains a package, `texlive.combine` generates the formats of that package, then stops and deletes everything else (so you only get `/share/texmf-var/web2c//*.fmt`). If `_buildFormatsFor` is not specified, it calls itself recursively for each package containing formats, passing along `paperSize` and all language packages. (Bonus points if one filters `paperSize` so that changing the size for `pdftex` does not recompile formats for `dvipdfmx`.)

I say "rough" because this is cumbersome to do with `texlive.combine` so I am holding it off until we get `texlive.buildEnv`.
