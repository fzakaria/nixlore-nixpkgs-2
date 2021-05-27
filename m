From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Thu, 27 May 2021 17:54:33 +0000
Message-ID: <121606.c849825912@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-849825912
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> You will need to add it to qiskit's `nativeBuildInputs` as well.

That doesn't make sense. Here are their setup files:
* qiskit-aer: https://github.com/Qiskit/qiskit-aer/blob/0.8.2/setup.py
* qiskit: https://github.com/Qiskit/qiskit/blob/0.26.2/setup.py. Qiskit effectively only requires the subpackages (``-terra, -aer, -aqua, -ignis``).

Specifically, ``pybind11`` is listed as both a ``setup_requirement`` and an ``install_requirement`` for ``qiskit-aer`` **only**, with the caveat that they admit that it's not strictly an install requirement. https://github.com/Qiskit/qiskit-aer/blob/629374cf0d1333e2f1c2f4fd38d2790d76f91911/setup.py#L72-L75. Why would we package it differently than what the original developers explicitly intended?

I have a clean build via ``nix-review`` on x86-64-linux without the changes you are suggesting @dotlambda.
```
16 packages built:
python38Packages.qiskit python38Packages.qiskit-aer python38Packages.qiskit-aqua python38Packages.qiskit-ibmq-provider python38Packages.qiskit-ignis python38Packages.qiskit-terra python38Packages.retworkx python38Packages.yfinance python39Packages.qiskit python39Packages.qiskit-aer python39Packages.qiskit-aqua python39Packages.qiskit-ibmq-provider python39Packages.qiskit-ignis python39Packages.qiskit-terra python39Packages.retworkx python39Packages.yfinance
```
