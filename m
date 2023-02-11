From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustup - OOM with 16GB RAM
Date: Sat, 11 Feb 2023 00:46:57 +0000
Message-ID: <215711.c1426537924@nixpkgs.nixlore.dev>
In-Reply-To: <215711@nixpkgs.nixlore.dev>
References: <215711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215711#issuecomment-1426537924
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a Nixpkgs issue.

If your hardware can't handle a build at full core breadth, it's up to you to reduce parallelism.

If a Nix build can cause your WM to get reaped, you need to fix that. Decrease its OOM score and increase Nix builds' OOM scores.  
Also, you need swap.

There isn't really anything we can do here. Moderating resource usage is up to the build processes themselves and they likely won't care either.  
We already provide some knobs if you're resource-constrained. Automatic systems here would add unwanted complexity.
