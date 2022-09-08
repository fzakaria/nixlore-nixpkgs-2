From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juicefs: init at 1.0.0
Date: Thu, 08 Sep 2022 02:38:26 +0000
Message-ID: <190118.rc965449811@nixpkgs.nixlore.dev>
In-Reply-To: <190118.patch.04eb0eba96af@nixpkgs.nixlore.dev>
References: <190118@nixpkgs.nixlore.dev> <190118.patch.04eb0eba96af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190118#discussion_r965449811
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/juicefs/default.nix b/pkgs/tools/filesystems/juicefs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  doCheck = false; # requires network access
> +
> +  postInstall = ''
> +    installShellCompletion --bash ${src}/hack/autocomplete/bash_autocomplete

References to `${src}` are unusual, and in this case, unneeded.
