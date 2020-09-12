From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sat, 12 Sep 2020 19:16:16 +0000
Message-ID: <97661.rc487439656@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc486443182@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc486443182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r487439656
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade/opencascade-oce-vtk.patch b/pkgs/development/libraries/opencascade/opencascade-oce-vtk.patch
> @@ -0,0 +1,20 @@
> +--- a/src/IVtkVTK/IVtkVTK_ShapeData.cxx	2020-09-04 10:24:46.000000000 +0200
> ++++ b/src/IVtkVTK/IVtkVTK_ShapeData.cxx	2020-09-04 10:58:12.000000000 +0200
> +@@ -104,7 +104,7 @@
> +                                     const IVtk_PointId  thePointId2,
> +                                     const IVtk_MeshType theMeshType)
> + {
> +-  vtkIdType aPoints[2] = { thePointId1, thePointId2 };
> ++  vtkIdType aPoints[2] = { static_cast<vtkIdType>(thePointId1), static_cast<vtkIdType>(thePointId2) };

Can you use `fetchpatch` to fetch it from an url? Or at least provide a link to a ticket?
