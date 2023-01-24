From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: remove libgccjit dependency
Date: Tue, 24 Jan 2023 00:14:23 +0000
Message-ID: <211334.rc1084700253@nixpkgs.nixlore.dev>
In-Reply-To: <211334.patch.210852bd518f@nixpkgs.nixlore.dev>
References: <211334@nixpkgs.nixlore.dev> <211334.patch.210852bd518f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211334#discussion_r1084700253
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -49,7 +50,7 @@ in
>        sha256 = "sha256-wQgVWz2kS+XkrqvCAUishizfDrCwGyVDAAU4Yzj4uYU=";
>      };
>      extraBuildInputs = [
> -      libgccjit #for libstdc++.so.6 and libgomp.so.1
> +      (lib.getLib gcc)  # for libstdc++.so.6 and libgomp.so.1

Does `stdenv.cc.cc.lib` work here?
