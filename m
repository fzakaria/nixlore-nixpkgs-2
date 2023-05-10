From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Wed, 10 May 2023 12:28:37 +0000
Message-ID: <230971.rc1189836746@nixpkgs.nixlore.dev>
In-Reply-To: <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.patch.7e50f350d309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1189836746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -102,6 +112,15 @@ buildNpmPackage' {
> [...]
> 
> +  postPatch = ''
> +    expectedElectronVersionMajor=$(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+')
> +    if [[ $expectedElectronVersionMajor != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
> +      echo 'ERROR: electron version mismatch'
> +      exit 1
> +    fi
> +    unset expectedElectronVersionMajor

```suggestion
    if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
      echo 'ERROR: electron version mismatch'
      exit 1
    fi
```
