From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] funlisp: init at 1.2.0
Date: Wed, 08 Mar 2023 14:30:26 +0000
Message-ID: <219773.rc1129528374@nixpkgs.nixlore.dev>
In-Reply-To: <219773.patch.0bd6b820bccb@nixpkgs.nixlore.dev>
References: <219773@nixpkgs.nixlore.dev> <219773.patch.0bd6b820bccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219773#discussion_r1129528374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/funlisp/default.nix b/pkgs/development/interpreters/funlisp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +     # Install library
> +     make PREFIX=$out install
> +
> +     # Default install only includes the library and manpage, so install
> +     # useful repl binary manually.
> +     install -d $out/bin
> +     install bin/funlisp $out/bin
> +  '';

```suggestion
  # the default install target installs only library and manpage; so we need to
  # install the other components manually
  postInstall = ''
    install -Dm755 -t $out/bin bin/funlisp
  '';
```

What about the other artifacts inside `bin/`?
