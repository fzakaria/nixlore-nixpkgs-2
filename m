From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Wed, 10 May 2023 11:12:47 +0000
Message-ID: <230821.rc1189751816@nixpkgs.nixlore.dev>
In-Reply-To: <230821.patch.8b54d13aac43@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev> <230821.patch.8b54d13aac43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#discussion_r1189751816
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -1,25 +1,70 @@
> [...]
>      flask
> +    prometheus-client
>    ];
>  
> +  postPatch = ''
> +    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
> +  '';
> +

```suggestion
  passthru = {
    inherit frontend;
  };
```

Allows building `pyCA.frontend` to iterate on just the frontend.
