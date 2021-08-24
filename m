From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst: init at 5.0.4
Date: Tue, 24 Aug 2021 22:31:55 +0000
Message-ID: <135575.rc695261262@nixpkgs.nixlore.dev>
In-Reply-To: <135575.patch.9b08b3eafd0e@nixpkgs.nixlore.dev>
References: <135575@nixpkgs.nixlore.dev> <135575.patch.9b08b3eafd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135575#discussion_r695261262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gst/default.nix b/pkgs/applications/version-management/git-and-tools/gst/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    git
> +    ghq
> +  ];
> +
> +  ldflags = ''
> +    -X=main.Version=${version}
> +  '';

```suggestion
  ldflags = [
    "-s" "-w" "-X=main.Version=${version}"
  ];
```
