From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kio-fuse: init at 5.0.1
Date: Fri, 24 Sep 2021 05:16:40 +0000
Message-ID: <138492.rc715322142@nixpkgs.nixlore.dev>
In-Reply-To: <138492.patch.2d28b801c3bb@nixpkgs.nixlore.dev>
References: <138492@nixpkgs.nixlore.dev> <138492.patch.2d28b801c3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138492#discussion_r715322142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/kio-fuse/default.nix b/pkgs/tools/filesystems/kio-fuse/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchgit {
> +    url = "https://invent.kde.org/system/kio-fuse.git";
> +    sha256 = "sha256-LSFbFCaEPkQTk1Rg9xpueBOQpkbr/tgYxLD31F6i/qE=";
> +    rev = "v${version}";
> +  };
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  buildInputs = [ kio fuse3 ];
> +  meta = with lib; {

please space the areas apart, makes reading it easier
```suggestion
  version = "5.0.1";
  
  src = fetchgit {
    url = "https://invent.kde.org/system/kio-fuse.git";
    sha256 = "sha256-LSFbFCaEPkQTk1Rg9xpueBOQpkbr/tgYxLD31F6i/qE=";
    rev = "v${version}";
  };
  
  nativeBuildInputs = [ cmake extra-cmake-modules ];
  
  buildInputs = [ kio fuse3 ];
  
  meta = with lib; {
```
