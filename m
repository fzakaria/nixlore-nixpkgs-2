From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Mon, 04 Jan 2021 13:38:51 +0000
Message-ID: <108378.rc551321534@nixpkgs.nixlore.dev>
In-Reply-To: <108378.patch.cda8b591a06b@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev> <108378.patch.cda8b591a06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#discussion_r551321534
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

Is this phase needed? The hook should run by itself. it just needs the wheel moved in a prePhase.
