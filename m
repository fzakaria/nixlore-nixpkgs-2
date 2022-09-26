From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 04:49:30 +0000
Message-ID: <192958.c1257478088@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257478088
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only remaining issue is if we can get a warning when the version is not found. Does anyone know if such a thing is possible in Nix?

I think the `meta.broken` predicate serves the same purpose.  If a user tries to build any version of cudnn against an unsupported CUDA version, they will get the "this package is marked as broken" error, along with instructions on how to proceed anyway.  This could be made clearer if there was some kind of "reason" field to go along with the `meta.broken` attribute, instead of requiring the user to find the derivation's source file in `nixpkgs` and hope there is a comment there.
