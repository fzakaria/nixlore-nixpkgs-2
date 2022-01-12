From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.osqp: 0.6.2.post0 -> 0.6.2.post5
Date: Wed, 12 Jan 2022 17:35:44 +0000
Message-ID: <154646.c1011290904@nixpkgs.nixlore.dev>
In-Reply-To: <154646@nixpkgs.nixlore.dev>
References: <154646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154646#issuecomment-1011290904
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rmcgibbo.
Closes #154235.
Closes #152771.

Here's current status on ``nix-review`` for x86_64-linux:

```
8 packages failed to build:
python310Packages.qiskit-aer python310Packages.qiskit-aqua python310Packages.qiskit-finance python310Packages.qiskit-ibmq-provider python310Packages.qiskit-ignis python310Packages.qiskit-optimization python39Packages.qiskit python39Packages.qiskit-ibmq-provider

11 packages built:
python310Packages.cvxpy python310Packages.osqp python310Packages.scikit-survival python39Packages.cvxpy python39Packages.osqp python39Packages.qiskit-aer python39Packages.qiskit-aqua python39Packages.qiskit-finance python39Packages.qiskit-ignis python39Packages.qiskit-optimization python39Packages.scikit-survival
```

I think that several of the python39Package failures are on ``master`` (due to websocket-client issues), I'll push another PR to fix those. ``python3Packages.qiskit*`` seems to fail due to ``numba`` not being supported on python 3.10 with current numba release.
