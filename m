From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.9.4 -> 0.10.0
Date: Sat, 16 Jan 2021 17:49:17 +0000
Message-ID: <109532.rc558981342@nixpkgs.nixlore.dev>
In-Reply-To: <109532.patch.cca0b0117b19@nixpkgs.nixlore.dev>
References: <109532@nixpkgs.nixlore.dev> <109532.patch.cca0b0117b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109532#discussion_r558981342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -105,6 +107,11 @@ in rustPlatform.buildRustPackage rec {
>      pipInstallPhase
>    '';
>  
> +  disabledTests = [

```suggestion
  preCheck = ''
    HOME=$TMPDIR
  '';
  disabledTests = [
```

```
/nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/lib/python3.8/os.py:213: in makedirs
    makedirs(head, exist_ok=exist_ok)
/nix/store/yi9a1fafijn0nf5m8qkmnl955vi2mncm-python3-3.8.6/lib/python3.8/os.py:223: in makedirs
    mkdir(name, mode)
E   PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
```
