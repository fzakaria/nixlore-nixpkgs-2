From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:35:39 +0000
Message-ID: <202347.rc1060701178@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.487e2955f8d0@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.487e2955f8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060701178
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/dumpnar/default.nix b/pkgs/tools/archivers/dumpnar/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/stephank/dumpnar";
> +    description = "Minimal tool to produce a Nix NAR archive.";
> +    license = licenses.lgpl2Plus;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.stephank ];
> +  };

This is code extracted from Nix itself. Trying to use Nix itself here was trouble. It significantly increases the built closure, plus it apparently looks for config causing errors even for simple things like creating a NAR. I didn't investigate beyond that point and simply extracted the code. (I had another use for it myself.)
