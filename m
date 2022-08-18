From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krunvm: add support for darwin
Date: Thu, 18 Aug 2022 03:43:28 +0000
Message-ID: <187003.rc948622356@nixpkgs.nixlore.dev>
In-Reply-To: <187003.rc947456764@nixpkgs.nixlore.dev>
References: <187003@nixpkgs.nixlore.dev> <187003.rc947456764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003#discussion_r948622356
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

I have moved the files to `share/krunvm`.
