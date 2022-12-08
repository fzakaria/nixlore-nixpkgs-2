From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fead: init at 0.1.3
Date: Thu, 08 Dec 2022 19:26:16 +0000
Message-ID: <200297.rc1043739828@nixpkgs.nixlore.dev>
In-Reply-To: <200297.rc1043702036@nixpkgs.nixlore.dev>
References: <200297@nixpkgs.nixlore.dev> <200297.rc1043702036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200297#discussion_r1043739828
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fead/default.nix b/pkgs/applications/misc/fead/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs src/fead.py
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  dontPatchShebangs = true;

The script is used for generating man pages, hence patching #! post patch, so it's no longer necessary at this stage.
