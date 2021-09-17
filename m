From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: Init at 8.0
Date: Fri, 17 Sep 2021 15:30:22 +0000
Message-ID: <108999.rc711155673@nixpkgs.nixlore.dev>
In-Reply-To: <108999.rc554781670@nixpkgs.nixlore.dev>
References: <108999@nixpkgs.nixlore.dev> <108999.rc554781670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108999#discussion_r711155673
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardviewer/default.nix b/pkgs/applications/science/electronics/openboardviewer/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src_wgl = fetchurl {
> +    url = "https://raw.githubusercontent.com/KhronosGroup/OpenGL-Registry/e82287b71f66a88194f4a39e35fdac83dbf72707/xml/wgl.xml";
> +    sha256 = "4f36192884ce3e95b3a27d4ae1763fa57aba677fd31b421f8c496140f17538b6";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    (SDL2.override { withStatic = true; }).dev
> +    gnumake cmake python3Full pkg-config zlib

After some investigation, the issue was a too new GCC version. GCC 10 causes that error, GCC 9 works fine.
