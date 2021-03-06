From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 04:07:38 +0000
Message-ID: <115220.rc588828494@nixpkgs.nixlore.dev>
In-Reply-To: <115220.rc588818526@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev> <115220.rc588818526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#discussion_r588828494
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cpuinfo/default.nix b/pkgs/development/python-modules/py-cpuinfo/default.nix
> @@ -15,6 +17,10 @@ buildPythonPackage rec {
>       sha256 = "10qfaibyb2syiwiyv74l7d97vnmlk079qirgnw3ncklqjs0s3gbi";
>    };
>  
> +  # On Darwin sysctl is used to read CPU information.
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ sysctl ];

I must be holding it wrong, but it doesn't work with just `propagatedBuildInputs` on `aarch64-darwin` for me.

With this:

```
  # On Darwin sysctl is used to read CPU information.
  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ sysctl ];

  preCheck = ''
    type -f sysctl
    exit 1
  '';
```

I see:

```
pytestCheckPhase
Executing pytestCheckPhase
/nix/store/l4ha6r368qyba7klmzgiyhbrxpcyqdc4-stdenv-darwin/setup: line 88: type: sysctl: not found
```

What am I missing?
