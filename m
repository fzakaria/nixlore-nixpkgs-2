From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: init at 10.1.1
Date: Tue, 28 Dec 2021 20:55:56 +0000
Message-ID: <152021.rc776070027@nixpkgs.nixlore.dev>
In-Reply-To: <152021.rc775663305@nixpkgs.nixlore.dev>
References: <152021@nixpkgs.nixlore.dev> <152021.rc775663305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152021#discussion_r776070027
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

Ghidra doesn't use the protobuf gradle plugin, but has its own custom task: https://github.com/NationalSecurityAgency/ghidra/blob/c51183f1a262c80d45aac48d4f3343c67b6bd41a/Ghidra/Debug/Debugger-gadp/build.gradle#L77-L96

I'll try to remove this task and change it to use the gradle plugin, and upstream that, as it'll make the packaging much easier: https://github.com/NationalSecurityAgency/ghidra/pull/3813
