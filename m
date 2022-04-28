From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Thu, 28 Apr 2022 22:50:28 +0000
Message-ID: <170566.rc861363986@nixpkgs.nixlore.dev>
In-Reply-To: <170566.patch.c25b74970d2b@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev> <170566.patch.c25b74970d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#discussion_r861363986
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/runitor/default.nix b/pkgs/tools/system/runitor/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  ldflags = [
> +    "-s" "-w" "-X main.Version=v${version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''

You can use `passthru.tests.version` to test the version. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/openshift/default.nix#L55 for an example.
