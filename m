From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencascade-occt without rapidjson breaks FreeCAD glTF export
Date: Fri, 14 Aug 2026 20:00:09 +0000
Message-ID: <156681.c5297601127@nixpkgs.nixlore.dev>
In-Reply-To: <156681@nixpkgs.nixlore.dev>
References: <156681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156681#issuecomment-5297601127
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fixed — `opencascade-occt` builds with `USE_RAPIDJSON` these days, and
glTF export works on FreeCAD 1.1.3 (x86_64-linux).

Exported a 10×20×30 mm box and parsed the result rather than just trusting the
file existed:

```
magic/version : glTF 2
chunks        : JSON 2540 B + BIN 648 B
primitives    : 6      (one per face)
vertices      : 24
triangles     : 12
bounds        : 0.03 for the 30 mm edge — mm→m conversion is right too
```

`RWGltf_CafWriter` running at all is a good sign as well, since OCCT only
builds that writer when RapidJSON is present. Closable?

(the explicit tessellate call is only needed headless — the GUI already
triangulates for display)
