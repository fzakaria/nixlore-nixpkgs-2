From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglvnd: 1.6.0 -> 1.7.0
Date: Mon, 02 Oct 2023 10:35:50 +0000
Message-ID: <255024.c1742777915@nixpkgs.nixlore.dev>
In-Reply-To: <255024@nixpkgs.nixlore.dev>
References: <255024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255024#issuecomment-1742777915
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I just realized meson isn't being used and the errors I saw was the `llvm` build timing out ofborg.

I should probably add a `badPlatforms` for static compilation, since that explicitly isn't supported by glvnd.

I'm not sure what the darwin-specific code is used for and I suspect it is because of other packages depending on `libglvnd` while they actually should depend on `libGL`. But its probably fine to leave alone for now.
