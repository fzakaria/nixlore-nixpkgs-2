From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-signal: fix v11 migration for SQLite
Date: Sun, 27 Nov 2022 22:37:31 +0000
Message-ID: <203359.rc1033021889@nixpkgs.nixlore.dev>
In-Reply-To: <203359.patch.9e3302d89733@nixpkgs.nixlore.dev>
References: <203359@nixpkgs.nixlore.dev> <203359.patch.9e3302d89733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203359#discussion_r1033021889
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -37,6 +37,14 @@ python3.pkgs.buildPythonPackage rec {
>        --replace "mautrix>=0.16.0,<0.17" "mautrix>=0.16.0"
>    '';
> 
> +  patches = [
> +    (pkgs.fetchpatch {

```suggestion
    (fetchpatch {
```

then add `fetchpatch` after `fetchFromGitHub` in the first line.
