From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 22:38:31 +0000
Message-ID: <152021.rc775663305@nixpkgs.nixlore.dev>
In-Reply-To: <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.patch.d5980565d166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775663305
X-GitHub-Login: risicle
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

This needs to be omitted in the darwin case. I don't _think_ it needs to be replaced with anything like `fixDarwinDylibNames` but I guess it can't hurt.
