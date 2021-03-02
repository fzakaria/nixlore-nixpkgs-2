From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 09:50:38 +0000
Message-ID: <114821.rc585418418@nixpkgs.nixlore.dev>
In-Reply-To: <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.patch.5a251359a84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r585418418
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/catatonit/default.nix b/pkgs/applications/virtualization/catatonit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = lib.optionals (!stdenv.hostPlatform.isMusl) [ glibc glibc.static ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    readelf -d $out/bin/cacatonit | grep 'There is no dynamic section in this file.'
> +    runHook postCheck
> +  '';

```suggestion
  doInstallCheck = true;
  installCheckPhase = ''
    readelf -d $out/bin/cacatonit | grep 'There is no dynamic section in this file.'
  '';
```
