From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 16:38:41 +0000
Message-ID: <201798.rc1029583224@nixpkgs.nixlore.dev>
In-Reply-To: <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.patch.aa26df57387e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1029583224
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/gen-deps b/pkgs/applications/version-management/sapling/gen-deps
> @@ -0,0 +1,87 @@
> [...]
> +  versionHash = "{version_hash}";
> +}}
> +"""
> +with open(gen_file, "w+") as f:
> +    f.write(out.strip())
> +
> +# Formamt the generated Nix file, which also serves as a syntax sanity check.
> +subprocess.run(["nixpkgs-fmt", gen_file])

Just a tiny suggestion here, you probably want to add `check=True` to the `run` function. Otherwise it will not throw if `nixpkgs-fmt` reports a non-zero exitcode.

https://docs.python.org/3/library/subprocess.html#subprocess.run
