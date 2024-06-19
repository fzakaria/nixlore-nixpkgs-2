From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd doesn't respect fileSystems.<name>.depends
Date: Wed, 19 Jun 2024 20:29:51 +0000
Message-ID: <217179.c2179421177@nixpkgs.nixlore.dev>
In-Reply-To: <217179@nixpkgs.nixlore.dev>
References: <217179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217179#issuecomment-2179421177
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur Well, currently `depends` literally only does anything in scripted stage 1. In stage 2 and in systemd stage 1, you have to use `x-systemd.requires-mounts-for=`, which is what the `overlay` stuff does. That's fine, but it's an incompatibility between scripted and systemd stage 1. So we need to either deprecate it or implement it, and it's really easy to implement (I just need to fixup https://github.com/NixOS/nixpkgs/pull/233707). It's a handy convenience for people I guess, though far from a necessary one.
