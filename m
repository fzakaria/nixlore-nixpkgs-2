From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Fri, 19 Aug 2022 17:23:02 +0000
Message-ID: <186224.rc950417323@nixpkgs.nixlore.dev>
In-Reply-To: <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev> <186224.patch.5f90d90447d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#discussion_r950417323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [
> +    flex       # We use local flex and bison as WORKSPACE sources fail
> +    bison      # .. to compile with newer glibc
> +    python3
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs .

```suggestion
    patchShebangs WORKSPACE
```
if only one file need patching, we should only patch that one. That is a lot faster.
