From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Sat, 12 Mar 2022 16:02:12 +0000
Message-ID: <160115.rc825318649@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r825318649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -10,7 +10,19 @@
> [...]
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  versions = builtins.fromJSON (readFile (./. + "/versions.json"));
> +  versionKey = if stdenv.isLinux then "linux" else system;
> +  products = versions.${versionKey} or throwSystem;
> +
> +  package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;

```suggestion
  package = if stdenv.isDarwin then ./darwin.nix else ./linux.nix ;
```
