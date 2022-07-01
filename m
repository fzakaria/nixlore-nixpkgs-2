From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 17:43:26 +0000
Message-ID: <179808.c1172576355@nixpkgs.nixlore.dev>
In-Reply-To: <179808@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#issuecomment-1172576355
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm keeping this as a draft while I'm searching for a proper solution for the `lchmod` issue.

What I think it is happening is that Discord is trying to write something based on where it is installed, however since this points to the `/nix/store` (that it is read-only and immutable) this will fail. I am assuming Discord is generally located in `HOME`, but I am not sure.

One trick for those cases is to use `wrapProgram --chdir`, forcing the binary to think that it is on another directory (in `HOME` in this case).
