From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 30 Mar 2023 17:07:57 +0000
Message-ID: <223664.c1490644694@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1490644694
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`backendStdenv.cc.cc` is a derivation, the unwrapped gcc, and `backendStdenv.cc.cc.lib` is one of its outputs; I didn't check if there's a way to remove it, and I think that'd be going too far:)

As such, `cc.cc.lib` is so deep, I wouldn't expect anyone to touch it, and I wouldn't expect anyone to assume that it have any particular semantics... What could potentially be a problem is that there's a certain amount of advice on matrix and elsewhere, that suggests to just use `stdenv.cc.cc.lib` whenever something (usually a binary python package) complains about libstdc++
