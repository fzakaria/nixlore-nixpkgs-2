From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Wed, 30 Nov 2022 12:47:20 +0000
Message-ID: <203395.c1332092228@nixpkgs.nixlore.dev>
In-Reply-To: <203395@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#issuecomment-1332092228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik it is used for plugins and not as common.

The following built-in plug-ins use Python:

- `lib/gimp/2.0/plug-ins/colorxhtml/colorxhtml.py`
- `lib/gimp/2.0/plug-ins/file-openraster/file-openraster.py`
- `lib/gimp/2.0/plug-ins/foggify/foggify.py`
- `lib/gimp/2.0/plug-ins/gradients-save-as-css/gradients-save-as-css.py`
- `lib/gimp/2.0/plug-ins/histogram-export/histogram-export.py`
- `lib/gimp/2.0/plug-ins/palette-offset/palette-offset.py`
- `lib/gimp/2.0/plug-ins/palette-sort/palette-sort.py`
- `lib/gimp/2.0/plug-ins/palette-to-gradient/palette-to-gradient.py`
- `lib/gimp/2.0/plug-ins/py-slice/py-slice.py`
- `lib/gimp/2.0/plug-ins/python-console/python-console.py`
- `lib/gimp/2.0/plug-ins/python-eval/python-eval.py`
- `lib/gimp/2.0/plug-ins/spyro_plus/spyro_plus.py`

I do not think we have any third-party Python plug-ins packaged in `gimpPlugins`.

> IMO, we should work in adding Gimp 2.99.x as an option for those that want it. Gimp 2.99.x will bring both GTK3 and Python 3 support, so this would fix two of our main deprecation targets in one package. Of course, this should be done in another PR, so I am giving this one a go.

The unstable version is packaged in https://github.com/NixOS/nixpkgs/pull/67576

I did not want to merge it to avoid increasing maintenance burden but perhaps we have no other choice if we want to preserve those plug-ins.
