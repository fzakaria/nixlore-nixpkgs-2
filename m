From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 23:13:38 +0000
Message-ID: <152021.rc775668795@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775663305@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775663305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775668795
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

Hmm. So this is a bit of a kludge (which I should really document). It's used to patch the `protoc` binary that's given to us by maven. Basically in the maven repo, there's a prebuilt protoc binary that is used during the build, and we use autoPatchelfHook to fix it up for nixos usage. Ideally we should use our own protoc binary, but I haven't found where in gradle to pass our own binary. I think it's only prebuilt for x86 and arm platforms.

As for why it's not necessary on macos, well macos has all the necessary native libraries, so it's not really necessary to fix it up.
