From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtual-ans: init at 3.0.2c
Date: Tue, 16 Jun 2020 17:50:36 +0000
Message-ID: <90624.rc441034362@nixpkgs.nixlore.dev>
In-Reply-To: <90624.patch.76dc375bb44e@nixpkgs.nixlore.dev>
References: <90624@nixpkgs.nixlore.dev> <90624.patch.76dc375bb44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90624#discussion_r441034362
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/virtual-ans/default.nix b/pkgs/applications/audio/virtual-ans/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = let unzipdir = "virtual_ans3"; in ''
> +      mkdir -p $out
> +      cp -R ${unzipdir}/* $out/
> +      ln -s $out/${startScript} $out/bin/virtual-ans
> +  '';
> +
> +  startScript = if stdenv.isx86_32 then "START_LINUX_X86"

Is using their startup script here required? From what i can tell that essentially just launches a binary, which we can also just do without that script.
