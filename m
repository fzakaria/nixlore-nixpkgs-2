From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: install completions
Date: Sat, 09 Sep 2023 09:24:21 +0000
Message-ID: <254162.rc1320524403@nixpkgs.nixlore.dev>
In-Reply-To: <254162.patch.f2278a8400ff@nixpkgs.nixlore.dev>
References: <254162@nixpkgs.nixlore.dev> <254162.patch.f2278a8400ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254162#discussion_r1320524403
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -31,6 +32,18 @@ stdenvNoCC.mkDerivation rec {
>  
>      runHook postInstall
>    '';
> +
> +  postInstall = ''

```suggestion
  postPhases = [ "postPatchelf" ];
  postPatchelf = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
```

`postInstall` is a little too early on Linux, unfortunately.
