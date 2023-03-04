From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reportlab: Move Pillow into propagatedBuildInputs
Date: Sat, 04 Mar 2023 09:50:46 +0000
Message-ID: <216761.r1324976512@nixpkgs.nixlore.dev>
In-Reply-To: <216761@nixpkgs.nixlore.dev>
References: <216761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216761#pullrequestreview-1324976512
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested it with cups-kyodialog and it fixes the filter issue. The error fixed in this PR can be reproduced on `master` with:
```console
$ nix-shell -I nixpkgs=. -p 'python3.withPackages(ps: with ps; [ reportlab ])' --run 'python3 -c "from reportlab.pdfgen import canvas"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/7rkm2qzgdyvrrzx0vasr8gj1w09zvc8s-python3-3.10.10-env/lib/python3.10/site-packages/reportlab/pdfgen/canvas.py", line 16, in <module>
    from reportlab import rl_config
  File "/nix/store/7rkm2qzgdyvrrzx0vasr8gj1w09zvc8s-python3-3.10.10-env/lib/python3.10/site-packages/reportlab/rl_config.py", line 45, in <module>
    _DEFAULTS=_defaults_init()
  File "/nix/store/7rkm2qzgdyvrrzx0vasr8gj1w09zvc8s-python3-3.10.10-env/lib/python3.10/site-packages/reportlab/rl_config.py", line 13, in _defaults_init
    from reportlab.lib.utils import rl_exec
  File "/nix/store/7rkm2qzgdyvrrzx0vasr8gj1w09zvc8s-python3-3.10.10-env/lib/python3.10/site-packages/reportlab/lib/utils.py", line 15, in <module>
    from PIL import Image
ModuleNotFoundError: No module named 'PIL'
```
Result of `nixpkgs-review pr 216761` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odoo

  1 package failed to build:

- python311Packages.cnvkit

  43 packages built:

- actdiag (python310Packages.actdiag)
- asciidoc-full-with-plugins
- blockdiag (python310Packages.blockdiag)
- cups-kyodialog
- cve-bin-tool
- hocr-tools (python310Packages.hocr-tools)
- hplip
- hplipWithPlugin
- maigret
- nwdiag (python310Packages.nwdiag)
- ocrfeeder
- ocrmypdf (python310Packages.ocrmypdf)
- paperless-ngx
- python310Packages.cnvkit
- python310Packages.easy-thumbnails
- python310Packages.reportlab
- python310Packages.rmrl
- python310Packages.rst2pdf
- seqdiag (python310Packages.seqdiag)
- python310Packages.sphinxcontrib-actdiag
- python310Packages.sphinxcontrib-blockdiag
- python310Packages.sphinxcontrib-nwdiag
- python310Packages.sphinxcontrib-seqdiag
- python310Packages.svglib
- python310Packages.xhtml2pdf
- python311Packages.actdiag
- python311Packages.blockdiag
- python311Packages.easy-thumbnails
- python311Packages.hocr-tools
- python311Packages.nwdiag
- python311Packages.ocrmypdf
- python311Packages.reportlab
- python311Packages.rmrl
- python311Packages.rst2pdf
- python311Packages.seqdiag
- python311Packages.sphinxcontrib-actdiag
- python311Packages.sphinxcontrib-blockdiag
- python311Packages.sphinxcontrib-nwdiag
- python311Packages.sphinxcontrib-seqdiag
- python311Packages.svglib
- python311Packages.xhtml2pdf
- rmfuse
- sasview
