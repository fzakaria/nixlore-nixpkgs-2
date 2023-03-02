From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Thu, 02 Mar 2023 16:36:17 +0000
Message-ID: <218870.rc1123396534@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1123396534
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/COPYING b/pkgs/development/lisp-modules/COPYING
> @@ -0,0 +1,22 @@
> +Copyright 2021-2023 Kasper Gałkowski
> +
> +Redistribution and use in source and binary forms, with or without
> +modification, are permitted provided that the following conditions are met:

I am tempted to ask, if there is an upstream repo for this code, and the license itself is different from Nixpkgs, is it a good idea to just _package_ `nix-cl`.

If not, I think it is better to create a subdirectory for the generator and put the files there. Both from the point of view of not mixing the generator codebase with the output, and also to be able to separate the Nix-evaluation-time files from this licensing (presumably we will get to three or five people editing the output side pretty quickly)
