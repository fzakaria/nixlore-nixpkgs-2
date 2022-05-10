From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Tue, 10 May 2022 01:20:52 +0000
Message-ID: <171862.rc868706312@nixpkgs.nixlore.dev>
In-Reply-To: <171862.patch.b330818d6962@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.patch.b330818d6962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r868706312
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +  };
> +
> +  # unpackPhase for i686 and x86_64 ovftool self-extracting bundles.
> +  ovftoolX86UnpackPhase = ''
> +    runHook preUnpack
> +    # This is a self-extracting shell script and needs a FHS environment to run.
> +    # In reality, it could be doing anything, which is bad for reproducibility.
> +    # Our postUnpack uses nix-hash to verify the hash to prevent problems.

Remove this comment if you are removing the nix-hash.
