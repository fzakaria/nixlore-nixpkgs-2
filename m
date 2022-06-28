From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afsctool: init at 1.7.0
Date: Tue, 28 Jun 2022 13:12:02 +0000
Message-ID: <176485.rc908462781@nixpkgs.nixlore.dev>
In-Reply-To: <176485.rc889755166@nixpkgs.nixlore.dev>
References: <176485@nixpkgs.nixlore.dev> <176485.rc889755166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176485#discussion_r908462781
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/afsctool/default.nix b/pkgs/tools/filesystems/afsctool/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake git ];
> +  buildInputs = [ zlib sparsehash darwin.apple_sdk.frameworks.CoreServices ];
> +
> +  meta = with lib; {
> +    description = "Utility that allows end-users to leverage HFS+/APFS compression";
> +    license = licenses.gpl3 ;

Actually the attached license file is incorrect. With this: https://github.com/RJVB/afsctool/blob/be437447b45db354400849b1f632cd8df3cf4732/src/ParallelProcess.cpp#L5 I'll just mark it as non-free.

I don't think that's intended though, so I raised it with upstream as well https://github.com/RJVB/afsctool/issues/56
