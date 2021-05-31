From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Mon, 31 May 2021 10:01:24 +0000
Message-ID: <121606.rc642372492@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.bb6aec6f4919@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.bb6aec6f4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r642372492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -32,7 +46,7 @@ buildPythonPackage rec {
>      qiskit-ibmq-provider
>      qiskit-ignis
>      qiskit-terra
> -  ];
> +  ] ++ lib.optionals withOptionalPackages optionalQiskitPackages;

```suggestion
  ] ++ lib.optionals withOptionalPackages [
    qiskit-finance
    qiskit-machine-learning
    qiskit-nature
    qiskit-optimization
  ];
```
