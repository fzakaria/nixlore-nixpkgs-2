From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: init at 0.3.5
Date: Mon, 17 Apr 2023 19:29:41 +0000
Message-ID: <226032.rc1169188768@nixpkgs.nixlore.dev>
In-Reply-To: <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
References: <226032@nixpkgs.nixlore.dev> <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226032#discussion_r1169188768
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix b/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "sha256-9TKXOKGsxtmyTGGVq7GDy4v3I9BF5SDc48dhrj1pw9Q";
> +  };
> +
> +  vendorSha256 = "sha256-IbWdq6t9tgly7MRRIRJK5sDHus+sF0AT843aI4quO3c=";
> +
> +  postConfigure = ''
> +    rm -rf ./.ci ./hack
> +  '';

I guess you added this because it otherwise tries to build those sub packages?
Use the following instead:

```suggestion
  subPackages = [ "." ];
```
