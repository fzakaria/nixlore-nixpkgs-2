From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Sat, 28 Oct 2023 18:15:45 +0000
Message-ID: <227442.rc1375302578@nixpkgs.nixlore.dev>
In-Reply-To: <227442.rc1375135441@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev> <227442.rc1375135441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#discussion_r1375302578
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -12,22 +12,38 @@ let
> [...]
> +            else if false ==   v then "no"
> +            else throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty {}) v}";
> +
> +      base = pkgs.formats.keyValue {
> +        mkKeyValue = lib.generators.mkKeyValueDefault { inherit mkValueString; } " ";
> +      };
> +      commaSeparated = [ "Ciphers" "KexAlgorithms" "Macs" ];
> +      spaceSeparated = [ "AuthorizedKeysFile" "AllowGroups" "AllowUsers" "DenyGroups" "DenyUsers" ];

I have added a comment trying to explain the situation with these options and where one can find out the right case for them, if more need to be added in the future.
