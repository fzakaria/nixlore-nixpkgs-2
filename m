From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 18:32:26 +0000
Message-ID: <248147.rc1289030532@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1289030532
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +, gobject-introspection
> +, gtk3
> +, wrapGAppsHook
> +}:
> +
> +python3.pkgs.buildPythonApplication (finalAttrs: {

Sigh, okay. Guess `buildPythonApplication` doesn't support the `finalAttrs` pattern yet.

```console
       error: value is a function while a set was expected

       at «none»:0: (source not available)
https://github.com/NixOS/nixpkgs/pull/248147 failed to build
```

So back to `rec`, sorry about that.

```suggestion
python3.pkgs.buildPythonApplication rec {
```
