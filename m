From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pattypan: init at 22.03
Date: Fri, 30 Sep 2022 13:17:02 +0000
Message-ID: <193698.rc984582076@nixpkgs.nixlore.dev>
In-Reply-To: <193698.rc984578360@nixpkgs.nixlore.dev>
References: <193698@nixpkgs.nixlore.dev> <193698.rc984578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193698#discussion_r984582076
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pattypan/default.nix b/pkgs/applications/misc/pattypan/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ copyDesktopItems jdk ant makeWrapper ];
> +  buildInputs = [ (lib.getLib dconf) ];
> +
> +  buildPhase = ''
> +  export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF8"
> +  ant

> Also you're not taking care of the `pre`/`post` hooks.

Could you elaborate? I added them because desktop items only work with them. Is there another way to do this?
