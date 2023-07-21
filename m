From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:15:04 +0000
Message-ID: <244696.rc1271116052@nixpkgs.nixlore.dev>
In-Reply-To: <244696.rc1270969728@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev> <244696.rc1270969728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#discussion_r1271116052
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -17,6 +18,15 @@
>  Args = Iterator[str]
>  
>  
> +# Latest release from neovim https://api.github.com/repos/tree-sitter/tree-sitter-bash/releases/latest
> +# TODO: Unhardcode this? Pass it in from nix?
> +MIN_TIMESTAMP = "2023-05-29T11:24:38Z"

It should be committed: I think it could be important to keep track of the date used to update the grammars. Theoretically the commit hashes should be enough, but such timestamp could be more easy to reason about.

Said so, maybe it is better to move it to [`default.nix`](https://github.com/NixOS/nixpkgs/blob/a1240ab9f02649dd48ce0ba10ab158e0061a04c5/pkgs/development/tools/parsing/tree-sitter/default.nix#L20) (with a proper comment), along side with other tree-sitter update variables.
