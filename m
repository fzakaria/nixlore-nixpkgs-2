From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Fri, 17 Jun 2022 20:41:59 +0000
Message-ID: <177962.c1159214103@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1159214103
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized I may have made a pretty fundamental mistake re: mono support in most recent versions of omnisharp, but first, some replies:

> My first concern with this is maintenance. If it's at all possible to share some of it with `omnisharp-roslyn`, that would be great. You'd probably need separate deps.nix, but most of the rest could probably be common.

I agree, especially since mono is still supported unlike my initial assumption.

> On Linux I just use a shell script. As long as it starts with "rider", unity will use the rider IDE plugin. I wonder if that's why my projects work in 1.38.2?

I do something similar, but using the vscode IDE plugin (https://github.com/elizagamedev/unity.el). It sounds like the rider one might be better, especially if it handles csc.rsp. I will have to try it out and see if that works with my setup.

To elaborate a bit more about my setup: I'm using Emacs 29 (i.e. compiled on master branch) with eglot. Using the latest omnisharp-roslyn in nixpkgs 22.05 results in a deluge of "missing assembly" errors, but this is only a recent phenomenon that's been happening since the switch away from a mono build. I'm not sure what the fundamental reason is that we are experiencing such different behavior here is, maybe it's the rider vs vscode plugin (I'll have to test that). If you're using lsp-mode, I know that automatically downloads its own version of omnisharp; maybe that's what's happening?

> I'm curious if you have any experience with debugging scripts in emacs. I started a discussion [corngood/vscode-unity-debug#1](https://github.com/corngood/vscode-unity-debug/discussions/1), but I'm not sure if it'll ping you.

Unfortunately, I've been lucky enough not to ever have to use a C# debugger, so I can't offer much input.

Okay, so, yes, the latest omnisharp versions do still support mono builds, something that I completely missed. Basically, when investigating this issue, I stumbled upon [this comment](https://github.com/OmniSharp/omnisharp-roslyn/issues/1948#issuecomment-1038914951), which led me to realize that the switch recently happened in nixpkgs, which in turn led me to believe that the switch to a new-style project in 1.38 meant no more mono support. Instead of having a dedicated omnisharp-roslyn-mono definition file, we can probably add `mono` as a `bool` parameter to the derivation to build the package with mono support enabled, or something similar. Then we could define both omnisharp-roslyn and an omnisharp-rosyln-mono in all-packages.nix.
