From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-qr: init at 0.1.0
Date: Sun, 11 Jul 2021 14:56:17 +0000
Message-ID: <129908.rc667493768@nixpkgs.nixlore.dev>
In-Reply-To: <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
References: <129908@nixpkgs.nixlore.dev> <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129908#discussion_r667493768
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill-qr/default.nix b/pkgs/tools/security/quill-qr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    util-linux
> +  ];
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +
> +    wrapProgram $out/bin/quill-qr.sh --prefix PATH : "${wrapperPath}"
> +  '';

It might be nice to do this in the `installPhase` as well, as to overwrite the least phases as possible. Though that's completely subjective, feel free to ignore this comment.
