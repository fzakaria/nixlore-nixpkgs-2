From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Wed, 15 Feb 2023 20:18:19 +0000
Message-ID: <194099.rc1107678319@nixpkgs.nixlore.dev>
In-Reply-To: <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev> <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#discussion_r1107678319
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tigerbeetledb";
> +    repo = pname;
> +    rev = "2023-02-13-weekly";
> +    sha256 = "sha256-OcVLFnzW140Drx/jQ6p3eW1ZDGXrRSM6eQ47L+Ub54A=";
> +  };
> +
> +  buildInputs = [ zig ];

`zig` is a build tool here and for cross-compilation you would probably want to use not host's, but build's tool. The usual way to do it is to use `nativeBuildInputs`: `nativeBuildInputs = [ zig ];`.

The rule of thumb is: if the tool is used at build tile it goes to `nativeBuildInputs`, if the tool is used at runtime (after package is installed) it belongs to `buildInputs`.
