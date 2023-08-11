From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Fri, 11 Aug 2023 01:17:03 +0000
Message-ID: <248326.rc1290814113@nixpkgs.nixlore.dev>
In-Reply-To: <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1290814113
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ meson ninja ];
> +
> +  # frozen only has internal make and bazel support
> +  # as it only consists of two source files, adding a
> +  # small meson file on the fly is the easiest option for
> +  # cross compilation support

```suggestion
  # frozen has a simple Makefile and a GN BUILD file as building scripts.
  # Since it has only two source files, the best course of action to support 
  # cross compilation is to create a small meson.build file.
  # Relevant upstream issue: https://github.com/cesanta/frozen/pull/71
```
