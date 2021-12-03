From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 03 Dec 2021 20:37:52 +0000
Message-ID: <147658.c985812300@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985812300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > another option would be to use `NIX_LDFLAGS = [ "-lstdc++" ];`. But this should probably fixed upstream if that's the case
> 
> this actually works. on systems other than nixos its not a problem so adding it upstream is a bit overkill

The reason why I proposed for upstream to fix it, is that there is a dependency on the c++ runtime, but it's not being explicit about it. I really do not like mandatory usage of dlopen, if it's a requirement, then you should just link explicitly to it.
