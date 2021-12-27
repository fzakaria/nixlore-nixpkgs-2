From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Mon, 27 Dec 2021 23:32:12 +0000
Message-ID: <152021.rc775671335@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775663305@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775663305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r775671335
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

So, turns out, it's possible to set the protoc binary. https://github.com/google/protobuf-gradle-plugin#customizing-protobuf-compilation

So I could probably omit copying prebuilt binaries and just patch the build.gradle to use our protoc instead.
