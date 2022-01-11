From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-applet-commandoutput: init at 2022-01-11
Date: Tue, 11 Jan 2022 09:16:36 +0000
Message-ID: <154485.rc781934379@nixpkgs.nixlore.dev>
In-Reply-To: <154485.patch.ebd6544b3eab@nixpkgs.nixlore.dev>
References: <154485@nixpkgs.nixlore.dev> <154485.patch.ebd6544b3eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154485#discussion_r781934379
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-applet-commandoutput/default.nix b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0hg5i8yq159263yz7jyhpi893c5c2kl59w03p9nnpw656xr6102b";
> +  };
> +
> +  # Adds the CMakeLists.txt not provided by upstream
> +  patches = [ ./cmake.patch ];
> +  postPatch = "rm build";
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  buildInputs = [ plasma-framework kwindowsystem plasma-pa ];

You probably don't need plasma-pa?
