From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Thu, 29 Sep 2022 23:32:02 +0000
Message-ID: <191718.rc984095623@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r984095623
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -28,21 +28,42 @@ Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, an
> [...]
> -- `extraPkgs` allows you to pass a function to include additional packages inside the FHS environment your AppImage is going to run in. There are a few ways to learn which dependencies an application needs:
> -  - Looking through the extracted AppImage files, reading its scripts and running `patchelf` and `ldd` on its executables. This can also be done in `appimage-run`, by setting `APPIMAGE_DEBUG_EXEC=bash`.
> +
> +- `extraInstall` specifies extra commands used for the install phase.
> +
> +  It allows you to reference the contents of the extracted appimage using a function argument, as shown in the example.
> +
> +- `extraPkgs` allows you to pass a function to include additional packages inside the FHS environment your AppImage is going to run in.

```suggestion
- `extraPkgs` allows you to include additional packages inside the FHS environment your AppImage is going to run in.
   The attribute is specified as a function that takes as argument the Nixpkgs package set.
```
