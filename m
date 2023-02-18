From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Sat, 18 Feb 2023 21:26:57 +0000
Message-ID: <215156.c1435772639@nixpkgs.nixlore.dev>
In-Reply-To: <215156@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#issuecomment-1435772639
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.gccgo12 is now missing its libucontext buildInput.
I'm not sure what is the best way to proceed, since the `nix eval` command used to generate the list in pkgs/development/compilers/gcc/12/default.nix:140 will not print this dependency because it is conditional.
So if we add libucontext to the list now, how do we make sure it does not go missing the next time the list is regenerated?
