From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telepresence: fix build
Date: Wed, 08 Jul 2020 22:29:56 +0000
Message-ID: <92743.rc451860377@nixpkgs.nixlore.dev>
In-Reply-To: <92743.patch.258bebd31de6@nixpkgs.nixlore.dev>
References: <92743@nixpkgs.nixlore.dev> <92743.patch.258bebd31de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92743#discussion_r451860377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -1,26 +1,33 @@
> [...]
> +          repo = "sshuttle";
> +          rev = sshuttleTelepresenceRev;
> +          sha256 = "1lp5b0h9v59igf8wybjn42w6ajw08blhiqmjwp4r7qnvmvmyaxhh";
> +        };
> +
> +        preBuild = ''
> +          export SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}"
> +        '';

```suggestion
        SETUPTOOLS_SCM_PRETEND_VERSION="${sshuttleTelepresenceRev}";
```
