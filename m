From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Mon, 04 Jan 2021 13:43:00 +0000
Message-ID: <108378.rc551323550@nixpkgs.nixlore.dev>
In-Reply-To: <108378.rc551321534@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev> <108378.rc551321534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#discussion_r551323550
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  postBuild = ''
> +    cd ../..
> +  '';
> +
> +  installPhase = ''

Also, I prefer the wheel to be build in a separate derivation, and then passed onto `buildPythonPackage` with `format = "wheel";`. Ideally the rust builder would also consist of hooks that we could use instead. An alternative solution would be to apply `toPythonModule` to `wasmer`, but I'm of the opinion we should only use that for non-wheel builds.
