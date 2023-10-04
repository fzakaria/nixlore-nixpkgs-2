From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 04 Oct 2023 21:24:14 +0000
Message-ID: <256307.rc1346484316@nixpkgs.nixlore.dev>
In-Reply-To: <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev> <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#discussion_r1346484316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +      runCommand "opentofu-plugin-test" { buildInputs = [ opentofu ]; } ''
> +          set -e
> +          # make it fail outside of sandbox
> +          export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
> +          cp ${mainTf} main.tf
> +          tofu init
> +          touch $out
> +        '';

```suggestion
    test = runCommand "opentofu-plugin-test" {
      buildInputs = [ opentofu ];
    } ''
      # make it fail outside of sandbox
      export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
      cp ${mainTf} main.tf
      tofu init
      touch $out
    '';
```

set -e should already be set here
