From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Wed, 29 Dec 2021 16:42:29 +0000
Message-ID: <152021.rc776410696@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775663305@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775663305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r776410696
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -0,0 +1,151 @@
> [...]
> +    outputHash = "sha256-tiJpctga2ddPJbO9qvYQBpDmpEn6ncCjfDIxg8YWs5U=";
> +  };
> +
> +  fixedDeps = stdenv.mkDerivation {
> +    pname = "${pname}-fixeddeps";
> +    inherit version;
> +
> +    nativeBuildInputs = [ autoPatchelfHook ];

While waiting for an answer on the ghidra MR, I included the changes in the form of a patchfile. This removes the need for fixeddeps derivation entirely, which is nice.
