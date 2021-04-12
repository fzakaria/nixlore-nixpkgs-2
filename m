From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.24.1 -> 0.25.0
Date: Mon, 12 Apr 2021 14:36:03 +0000
Message-ID: <118729.c817865836@nixpkgs.nixlore.dev>
In-Reply-To: <118729@nixpkgs.nixlore.dev>
References: <118729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118729#issuecomment-817865836
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> ```
> python3.8-qiskit-aqua> Requirement already satisfied: numpy<=1.20.1,>=1.17 in /nix/store/pwjsgyqgsvqi5wg5h7rqk57i9qv9lqyc-python3.8-numpy-1.20.1/lib/python3.8/site-packages (from qiskit-aqua==0.9.0) (1.20.1)
> python3.8-qiskit-aqua> Requirement already satisfied: yfinance<=0.1.55 in /nix/store/rl858rjjm13385hs9v5ksh3nhkcvpiai-python3.8-yfinance-0.1.55/lib/python3.8/site-packages (from qiskit-aqua==0.9.0) (0.1.55)
> python3.8-qiskit-aqua> ERROR: Could not find a version that satisfies the requirement h5py<=3.1.0 (from qiskit-aqua)
> python3.8-qiskit-aqua> ERROR: No matching distribution found for h5py<=3.1.0
> ```
This should be fixed now. I hadn't realized that ``qiskit-aqua`` had pinned all of its dependencies to <= the current versions, which obviously doesn't work with ``nixpkgs``'s rolling releases. Fixed by unpinning all requirements in ``requirements.txt``.
