From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 04 Oct 2023 21:22:47 +0000
Message-ID: <256307.rc1346483051@nixpkgs.nixlore.dev>
In-Reply-To: <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev> <256307.patch.7a9c41090e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#discussion_r1346483051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +    vendorHash = "sha256-3jQfIIZOgOmNHQ06rXz+3QTZ37WcuCc7A7/MhC7udrg=";
> +    ldflags = [ "-s" "-w" ];
> +
> +    postConfigure = ''
> +        # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
> +        substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
> +          --replace "/bin/stty" "${coreutils}/bin/stty"
> +      '';

```suggestion
      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
      substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
        --replace "/bin/stty" "${coreutils}/bin/stty"
    '';
```
I am surprised that go is not complaining about this
