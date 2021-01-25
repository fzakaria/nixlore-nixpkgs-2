From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 25 Jan 2021 14:48:44 +0000
Message-ID: <100655.c766867578@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766867578
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From a quick survey of the libcapsule and steam-runtime-tools source code, I think we're getting this right?

Yes, probably. I just got confused because there's an extra `soname:` entry exclusive to `libGLX_indirect.so.0`, instead of letting `soname-match:libGLX_*.so.*` catch it. From this and the comment above it, I thought it to be more important than it actually is based on what you're telling me.

Anyway, I just tested without that commit, and it works just as well as before on both 32 and 64 bit games. I also rebased a more recent version of nixpkgs, and refactored the `buildEnv` commit.

I think on the nix side this is good to go. I'm later going to open a draft PR to nixpkgs, for review here. On the Steam side, we need give @smcv proper time to review the changes to steam-runtime-tools and SteamLinuxRuntime, answer to his feedback, and test with a full portable build. About that, you mentioned opening an issue on those repos with a link to my branch, after which you would be able to review and merge. I've already created an account on the Steam Cloud Gitlab, but I'd just like to confirm that this is the right thing to do.
