From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sun, 29 Nov 2020 16:28:22 +0000
Message-ID: <105098.rc532232773@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106763@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532232773
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> -      value.source = pkgs.writeText "${name}.pam" service.text;
> -    };
> -
> -in
> -
> -{
> +  makePAMService = name: service: let
> +    argumentToString = value: if hasInfix " " value then "[${escape [ "]" ] value}]" else value;

I can't see how that would work. Could you give an example?
`attrsOf (nullOr str)` might be better. It would look like this, assuming we have a `render` function outputting the result from a single argument (name, value pair):
```
>>> render { name = "debug"; value = null; }
"debug"
>>> render { name = "umask"; value = "0027"; }
"umask=0027"
```

Usage:
```
args = {
  debug = null;
  umask = "0027";
};
```
