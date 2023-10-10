From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Tue, 10 Oct 2023 06:13:01 +0000
Message-ID: <258328.c1754467991@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1754467991
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
echo $PYTHONPATH
```
```console
/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/site-packages
```

Looks like there's a ``PYTHONPATH`` mismatch happening between python3.11 and python3.10.
This doesn't happen with ``torchWithCuda``. This leads me to believe something is getting set wrong only with ``torchWithRocm``.
Upon further inspection, it seems like ``PYTHONPATH`` is getting cut short, compared to the CUDA version's ``PYTHONPATH``.
The problem goes away if I remove ``rocmtoolkit-joined`` from ``propagatedBuildInputs``. hmm...
