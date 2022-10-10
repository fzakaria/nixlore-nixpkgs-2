From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Mon, 10 Oct 2022 21:58:27 +0000
Message-ID: <194578.c1273853970@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1273853970
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated PR to add `-DENABLE_JACK=ON`

Tested on https://github.com/NixOS/nixpkgs/commit/31b147d1613df86466bc5bf0cca86e0fd990df5f:

```console
info: ---------------------------------
info:   Loaded Modules:
...
info:     linux-jack.so
...
info: ---------------------------------

info: ------------------------------------------------
info: Loaded scenes:
info: - scene 'Main':
info:     - source: 'obs music in' (jack_output_capture)
info:         - monitoring: monitor and output
info:     - source: 'obs mic in' (jack_output_capture)
info:         - monitoring: monitor and output
...
info: ------------------------------------------------
```

It works! 🎉 

Qt is still sad:

```console
info: Qt Version: 5.15.5 (runtime), 5.15.5 (compiled)
```

Current PR is missing at least the `qt6Packages.callPackage` change from a [previously working commit](https://github.com/NixOS/nixpkgs/commit/f975db709dffadd1bb4ad6b8e3a0a5d3325188c2#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R30423).
