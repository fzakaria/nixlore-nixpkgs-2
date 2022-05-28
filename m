From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Sat, 28 May 2022 11:07:04 +0000
Message-ID: <173782.rc884120695@nixpkgs.nixlore.dev>
In-Reply-To: <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r884120695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    meson
> +    ninja
> +    python3.pkgs.wrapPython
> +  ];
> +  propagatedBuildInputs = [
> +    gobject-introspection
> +    python3
> +  ];

Then it should at least be commented on. And Python probably does not need to be propagated.

```suggestion
  ];

  buildInputs = [
    python3
  ];

  propagatedBuildInputs = [
    # So that the compiler can find GIR files.
    gobject-introspection.setupHook
  ];
```
