From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Tue, 20 Oct 2020 15:54:37 +0000
Message-ID: <101179.rc508641491@nixpkgs.nixlore.dev>
In-Reply-To: <101179.rc508623029@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.rc508623029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r508641491
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  rev = "7f0cd38dae5cd77ac58adf97896ac0f41af759fc";
> +  sha256 = "1z45wz0cfghirp2pwj6q8yqzpaafx5m7h206aj1wnqqb1k7qvwx4";
> +
> +  inherit (llvmPackages_8) llvm clang-unwrapped;
> +
> +in stdenv.mkDerivation {
> +  name = "lldb-rust-enabled";
> +  version = "git-${rev}";

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
