From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 15:28:56 +0000
Message-ID: <100085.rc502801936@nixpkgs.nixlore.dev>
In-Reply-To: <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.patch.4600ea9c31f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502801936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  configurePhase = ''
> +    patchShebangs quotehostinfo
> +  '';
> +
> +  patches = [ ./build.patch ];

Instead of a single patch in the source tree, could you use `fetchpatch` to fetch the three files separately:

* `https://github.com/jtojnar/miranda/commit/be62d2150725a4c314aa7e3e1e75a165c90be65d.patch`
* `https://github.com/jtojnar/miranda/commit/048754606625975d5358e946549c41ae7b5d3428.patch`
* `https://github.com/jtojnar/miranda/commit/aea0a118a802a0da6029b781f7cfd388224263cf.patch`

and add a comment why each of them is necessary?
