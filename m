From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 20:13:27 +0000
Message-ID: <158486.rc1059791064@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc1059690114@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc1059690114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059791064
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,252 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +    util-linux
> +    which
> +  ]
> +  ++ map (lib.flip builtins.getAttr userArgs) extraNativeBuildInputNames
> +  ;

Then I guess I'll just remove it and let users override the `buildInputs` and `nativeBuildInputs` with `.overrideAttrs`.

I'll then pass `conmon` by default and specify `conmon = null;` for apptainer, which doesn't need it.
