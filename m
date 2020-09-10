From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Thu, 10 Sep 2020 15:42:47 +0000
Message-ID: <97661.rc486445399@nixpkgs.nixlore.dev>
In-Reply-To: <97661.rc486443182@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev> <97661.rc486443182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#discussion_r486445399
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

Sorry, was writing this before reading your description. It would be a good idea to submit this patch for upstream review.
