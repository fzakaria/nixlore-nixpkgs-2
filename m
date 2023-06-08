From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Thu, 08 Jun 2023 08:45:44 +0000
Message-ID: <236590.c1582157336@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-1582157336
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildFHSEnv provides absolutely no sandboxing guarantees. It's designed to be as transparent as possible; a compatibility layer.

Having sandboxing capabilities could be a nice extra but it's not the intended function of buildFHSEnv. In fact, NixOS itself provides very little (if any) real sandboxing capabilities to begin with.

I don't know how firejail works but the FHSEnv script does not elevate any privileges; it can only access what's already there. If some sandboxing tool was to limit i.e. the filesystem view via a userns and runs the FHSEnv inside that, the FHSEnv should only be able to access that limited view of the filesystem too, not anything more.

What happens when you try to run a FHSEnv in a firejail? Are you able to access paths you shouldn't be?
