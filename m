From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 19 Apr 2023 12:45:39 +0000
Message-ID: <224834.rc1171285329@nixpkgs.nixlore.dev>
In-Reply-To: <224834.rc1171193734@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev> <224834.rc1171193734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#discussion_r1171285329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -2,12 +2,90 @@
> [...]
> +      pathType /.
> +      => "directory"
> +
> +      pathType /some/file.nix
> +      => "regular"
> +  */
> +  pathType = path:
> +    # TODO: Once Nix 2.14 is released, switch to `builtins.readFileType`:

Done. Also take a look at https://github.com/NixOS/nix/pull/7447#issuecomment-1514636704
