From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yutto: 2.0.0b16 -> 2.0.0b17
Date: Wed, 04 Jan 2023 02:51:29 +0000
Message-ID: <206987.rc1061099345@nixpkgs.nixlore.dev>
In-Reply-To: <206987.rc1060997287@nixpkgs.nixlore.dev>
References: <206987@nixpkgs.nixlore.dev> <206987.rc1060997287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206987#discussion_r1061099345
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -7,14 +7,18 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-kgoQUX2l5YENEozcnfluwvcAO1ZSxlfHPVIa9ABW6IU=";
> +    sha256 = "sha256-P7K3bt8MXD6HoJ7duQ9lG99yj0lVwn9SqEEC/TUudK4=";
>    };
>  
> +  postPatch = ''
> +    sed -i -e 's/4.21.9/4.21.8/' setup.py

```suggestion
    # relax protobuf version constraint
    sed -i -e 's/4.21.9/4.21.8/' setup.py
```

Is this OK?
