From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 04:40:40 +0000
Message-ID: <232576.c1592345442@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592345442
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs iirc `builtins.fetchGit` isn't available in restricted evaluation environments even with a hash declared.

Also I suppose now that I think of it again, the purpose of uploading this source tarball to `tarballs.nixos.org` is really just to establish the process in which others can update it with `stage0-posix` releases, as opposed to having it on my personal GitHub repo. As it's all source code it wouldn't differ in terms of security than fetching a tarball for any other package from any 3rd party source, and the "clean room" benefits of building in hydra maybe isn't integral?

Maybe persuading upstream to publish release tarballs in `nar` or `shar` formats would also solve the issue of maintenance.
