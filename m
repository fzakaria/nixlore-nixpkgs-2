From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-12-16 -> nightly-2023-04-10
Date: Wed, 26 Apr 2023 18:26:36 +0000
Message-ID: <225831.rc1178247432@nixpkgs.nixlore.dev>
In-Reply-To: <225831.rc1178229359@nixpkgs.nixlore.dev>
References: <225831@nixpkgs.nixlore.dev> <225831.rc1178229359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225831#discussion_r1178247432
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/unify-dasp-version.patch b/pkgs/applications/emulators/ruffle/unify-dasp-version.patch
> @@ -0,0 +1,113 @@
> [...]
> ++++ b/Cargo.toml
> +@@ -71,3 +71,6 @@ inherits = "release"
> + 
> + [profile.web-wasm-extensions]
> + inherits = "release"
> ++
> ++[patch.crates-io]
> ++dasp_sample = { git = "https://github.com/RustAudio/dasp", rev = "f05a703" }

Tried this, but cargo treats this as distinct from the existing reference to dasp_sample at `f05a703`, so it still fails to build. I could make the existing git reference use a long hash if you think that would be better, in exchange for a slightly larger diff. WDYT?
