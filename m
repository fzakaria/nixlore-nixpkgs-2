From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Tue, 28 Jul 2020 20:22:54 +0000
Message-ID: <93793.rc461855570@nixpkgs.nixlore.dev>
In-Reply-To: <93793.rc460728201@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.rc460728201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r461855570
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/farge/default.nix b/pkgs/applications/graphics/farge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sdushantha";
> +    repo = "farge";
> +    rev = "f8fa80f7bebc174ab38efb02292b4d0dec03a7dc";
> +    sha256 = "08z7dgc3wygl6s922s4gsi2fkrfmghzy82ivnivxr293b9mll7ar";
> +  };
> +
> +  propagatedBuildInputs = with pkgs;

I think the main difference between propagatedBuildInputs and buildInputs is that: If a derivation A has a derivation B in its buildInputs, and derivation B has some derivations C, D, E in its propagatedBuildInputs, then A can see B, C, D and E in its `PATH` variable at build-time (and therefore A can, for example, save the path to C, D and E and execute them later at run-time). If C, D, and E are in the buildInputs (instead of propagatedBuildInputs) of B, then A only has B in its `PATH` at run-time. I hope someone corrects me if I'm wrong :upside_down_face: 

But, I'm fairly certain that Nix doesn't "sandbox" any executables by default. What I mean is that the environment in which farge runs is the same as the environment from which it is executed, so `PATH` isn't changed by Nix, and `farge` can't find its buildInputs at run-time. But, this can be fixed easily, using the `makeWrapper` and `wrapProgram` shell functions from stdenv. I always use [ripgrep](https://github.com/BurntSushi/ripgrep) to find out real-world examples of how to use NIx functions, and it seems you can just do something like this: `wrapProgram $out/bin/farge --prefix PATH : ${stdenv.lib.makeBinPath buildInputs}` (in `postInstall` for example) to make all buildInputs visible to farge via the `PATH` variable at run-time.

Now, I wonder how you got the packages available at run-time, though. Could it be that you already have wl-clipboard, slurp and grim installed in your user environment, maybe? Or ran farge from `nix-shell`? If not, I have probably misunderstood something.
