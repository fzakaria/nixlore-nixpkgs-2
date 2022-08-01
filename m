From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-cm-push: init at 0.10.3
Date: Mon, 01 Aug 2022 05:57:14 +0000
Message-ID: <183946.rc934161518@nixpkgs.nixlore.dev>
In-Reply-To: <183946.patch.11a6b7ea4a16@nixpkgs.nixlore.dev>
References: <183946@nixpkgs.nixlore.dev> <183946.patch.11a6b7ea4a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183946#discussion_r934161518
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-cm-push.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-cm-push.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-trTCDlwwru4wzFh4KW+sPqaU5ckcnmhG3wBZ4Ni1B8Y=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd $out
> +      git rev-parse HEAD > $out/COMMIT
> +      find "$out" -name .git -print0 | xargs -0 rm -rf
> +    '';

I think it's fine if we just set `-X main.Revision=v${version}` in `ldflags`, instead of doing the exact commit ID extraction dance.
