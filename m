From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove outdated multiple versions of Qt stuff
Date: Tue, 03 Jan 2023 20:36:39 +0000
Message-ID: <208867.rc1060936381@nixpkgs.nixlore.dev>
In-Reply-To: <208867.patch.bf5a65096c94@nixpkgs.nixlore.dev>
References: <208867@nixpkgs.nixlore.dev> <208867.patch.bf5a65096c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208867#discussion_r1060936381
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -2,14 +2,9 @@
> [...]
>  
> -1.  There are usually multiple supported versions of Qt in Nixpkgs.
> -    All of a package's dependencies must be built with the same version of Qt.
> -    This is similar to the version constraints imposed on interpreted languages like Python.
> -2.  Qt makes extensive use of runtime dependency detection.
> -    Runtime dependencies are made into build dependencies through wrappers.
> +However, Qt makes extensive use of runtime dependency detection.
> +In nixpkgs, those runtime dependencies are made into build dependencies through wrappers.

If I didn't know already, I would think *made into build dependencies* here means that the build will error out when runtime dependencies are missing during build-time.

Is there a way we can rephrase and signal correctly that this is adds *tracking* for runtime dependencies at build-time?
