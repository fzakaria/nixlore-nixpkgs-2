From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krunvm: add support for darwin
Date: Wed, 17 Aug 2022 05:34:15 +0000
Message-ID: <187003.rc947466842@nixpkgs.nixlore.dev>
In-Reply-To: <187003.rc947456764@nixpkgs.nixlore.dev>
References: <187003@nixpkgs.nixlore.dev> <187003.rc947456764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003#discussion_r947466842
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/krunvm/default.nix b/pkgs/applications/virtualization/krunvm/default.nix
> @@ -22,17 +27,35 @@ stdenv.mkDerivation rec {
> [...]
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  postInstall = ''
> +    mkdir -p $out/etc
> +    install -D -m755 ${buildah-unwrapped.src}/docs/samples/registries.conf $out/etc/containers/registries.conf
> +    install -D -m755 ${buildah-unwrapped.src}/tests/policy.json $out/etc/containers/policy.json
> +  '';

This is due to the logic of `krunvm` to find configuration:

https://github.com/containers/krunvm/blob/ba9e585085cd02d0912d0aa254617e4299ade2b2/src/utils.rs#L29-L38

Maybe we can patch this code and move that configuration elsewhere.
