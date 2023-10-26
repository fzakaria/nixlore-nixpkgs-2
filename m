From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Thu, 26 Oct 2023 15:57:44 +0000
Message-ID: <251858.rc1373402260@nixpkgs.nixlore.dev>
In-Reply-To: <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1373402260
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +          type = "Application";
> +          mimeTypes = [ "x-scheme-handler/devpod" ];
> +        })
> +      ];
> +
> +      postInstall = ''
> +        ln -sf ${cli}/bin/devpod $out/bin/devpod-cli
> +        mv $out/bin/devpod-desktop $out/bin/DevPod

Is the CamelCase intended? The `devpop-{cli,desktop}` pattern strikes me as good tab-completion experience, while the CamelCase one would be poor for those with case insenitive tab completion enabled.
