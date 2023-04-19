From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 19 Apr 2023 11:19:00 +0000
Message-ID: <224834.rc1171193734@nixpkgs.nixlore.dev>
In-Reply-To: <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev> <224834.patch.378bf1a6192a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#discussion_r1171193734
X-GitHub-Login: roberth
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

2.14 was not a success, but 2.15 is out now.
This can be upgraded to a polyfill now.
