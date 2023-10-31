From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Tue, 31 Oct 2023 09:33:03 +0000
Message-ID: <254264.rc1377294453@nixpkgs.nixlore.dev>
In-Reply-To: <254264.rc1376416692@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.rc1376416692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1377294453
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  # Also expose the udev rules here, so it can be used as:
> +  #   services.udev.packages = [ pkgs.bazecor ];
> +  # to allow non-root modifications to the keyboards.
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/bazecor-* $out/bin/bazecor

Thanks, this is actually a symptom of me forgetting to set `meta.mainProgram`! Now done in the latest force push, such that your first approach should work out of the box (no `apps` necessary).
