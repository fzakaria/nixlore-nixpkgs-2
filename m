From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: init at 2.3.0
Date: Sat, 26 Sep 2020 23:50:09 +0000
Message-ID: <98880.rc495507261@nixpkgs.nixlore.dev>
In-Reply-To: <98880.patch.e3a920bfa9a6@nixpkgs.nixlore.dev>
References: <98880@nixpkgs.nixlore.dev> <98880.patch.e3a920bfa9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98880#discussion_r495507261
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terranix/default.nix b/pkgs/applications/networking/cluster/terranix/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "terranix";
> +    rev = "2.3.0";
> +    sha256 = "030067h3gjc02llaa7rx5iml0ikvw6szadm0nrss2sqzshsfimm4";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,core,modules,lib}
> +    mv bin core modules lib $out/

I think the arguments to `mkdir` do not make sense, as your `mv` immediately afterwards overwrite them. How about this simpler version?

```suggestion
    mkdir -p $out
    mv bin core modules lib $out/
```
