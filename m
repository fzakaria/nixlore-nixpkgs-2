From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_3: init at 3.10.0
Date: Tue, 29 Jun 2021 23:47:27 +0000
Message-ID: <128593.rc661035253@nixpkgs.nixlore.dev>
In-Reply-To: <128593.r695587031@nixpkgs.nixlore.dev>
References: <128593@nixpkgs.nixlore.dev> <128593.r695587031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128593#discussion_r661035253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/3.10.0.nix b/pkgs/development/tools/kustomize/3.10.0.nix
> @@ -0,0 +1,41 @@
> [...]
> +  rev = "602ad8aa98e2e17f6c9119e027a09757e63c8bec";
> +
> +  buildFlagsArray = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    ''
> +      -ldflags=
> +        -s -X ${t}.version=${version}
> +           -X ${t}.gitCommit=${rev}
> +    '';

```suggestion
  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in [
    "-s -w"
    "-X ${t}.version=${version}"
    "-X ${t}.gitCommit=${rev}"
  ];
```
