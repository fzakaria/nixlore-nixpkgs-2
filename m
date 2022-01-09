From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 18:07:42 +0000
Message-ID: <154154.rc780814135@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.890177bc711c@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.890177bc711c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780814135
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -45,6 +45,23 @@ rec {
> [...]
> +    let
> +      s = builtins.toJSON (if builtins.isPath arg then "${arg}" else toString arg);
> +    in
> +      replaceChars [ "%" "$" ] [ "%%" "$$" ] s;
> +
> +  # Quotes a list of arguments into a single string for use in a Exec*
> +  # line.
> +  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;

I don't think we need this anymore.
