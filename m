From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 12:24:08 +0000
Message-ID: <139294.rc715566659@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r715566659
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [ drat-trim ];
> +  outputs = [ "out" "dev" "lib" ];
> +  doCheck = true;
> +
> +  # 'make test' assumes that /etc/passwd is not writable.
> +  prePatch = ''
> +    patch -p1 -i ${./writable-passwd-is-ok.patch}
> +  '';

```suggestion
  patches = [ ./writable-passwd-is-ok.patch ];
```
