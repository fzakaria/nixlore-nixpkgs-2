From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compilers/nim: do not modify hardening flags
Date: Tue, 18 Jul 2023 11:02:54 +0000
Message-ID: <243803.rc1266611084@nixpkgs.nixlore.dev>
In-Reply-To: <243803.patch.5618a3ee6607@nixpkgs.nixlore.dev>
References: <243803@nixpkgs.nixlore.dev> <243803.patch.5618a3ee6607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243803#discussion_r1266611084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/ws/default.nix b/pkgs/development/nim-packages/ws/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "treeform";
> +    repo = "ws";
> +    rev = final.version;
> +    hash = "sha256-3wVi6CjMTjcc5MJEozJN6W3TuYDb53w2MDCsv6lMH0k=";
> +  };
> +  preCheck = "rm tests/test_ws.nim tests/test_timeout.nim";
> +  meta = final.src.meta // {

Please copy the meta that src provides. It makes it a lot easier for other people to discover the homepage.

Also those packages do not seem to have meta.maintainer which is not allowed according to the contributing guide.
