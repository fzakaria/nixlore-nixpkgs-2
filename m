From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm-mapkubeapis: init at 0.1.0
Date: Tue, 21 Feb 2023 18:50:33 +0000
Message-ID: <217530.rc1113451817@nixpkgs.nixlore.dev>
In-Reply-To: <217530.patch.b73f7b029fcb@nixpkgs.nixlore.dev>
References: <217530@nixpkgs.nixlore.dev> <217530.patch.b73f7b029fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217530#discussion_r1113451817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # NOTE: Remove the install and upgrade hooks.
> +  postPatch = ''
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +  '';
> +
> +  checkPhase = ''
> +  '';

Why is this set to an empty string? Were there some tests failing? If so, please set `doCheck` to false, and leave a comment why next to it.
