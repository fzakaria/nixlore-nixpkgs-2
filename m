From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kicad: 5.1.8 -> 5.1.9
Date: Fri, 08 Jan 2021 09:08:25 +0000
Message-ID: <107467.c756640337@nixpkgs.nixlore.dev>
In-Reply-To: <107467@nixpkgs.nixlore.dev>
References: <107467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107467#issuecomment-756640337
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yes, the traditional PR merge as i find an issue and start working on it :D

3D models in kicad-unstable don't work (this issue is not introduced in this PR)
the packages3d install path changed, to adjust this:
under preferences -> configure paths, change `KISYS3DMOD` from
`kicad-packages3d-2020-12-23/share/kicad/modules/packages3d/`
to
`kicad-packages3d-2020-12-23/share/kicad/3dmodels/`
(`s/modules\/packages3d/3dmodels/`)
a popup should warn you that this change is temporary, you'll have to re-do it every time you start kicad
or modify the package to use the new path in the wrapper  
the newest kicad source has more advanced issues with 3D model paths ([open issue](https://gitlab.com/kicad/code/kicad/-/issues/7054)) which i'm waiting to be resolved before opening a PR
