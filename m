From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 11:25:58 +0000
Message-ID: <245930.rc1288339546@nixpkgs.nixlore.dev>
In-Reply-To: <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.patch.7f6f891cb6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1288339546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  + lib.optionalString enableSnapper ''
> +    substituteInPlace src/btrfs-assistant.conf \
> +      --replace '/usr/bin/snapper' "${snapper}/bin/snapper"
> +  '';
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${runtimeDeps}"
> +  ];

Usually we "factor" a variable when it is used in more than one place. When it is used in only one place like that, we bring the `let . . . in` right near:

```suggestion
  qtWrapperArgs = let
    runtimeDeps = lib.makeBinPath ([
      coreutils
      util-linux
    ]
    ++ lib.optional enableSnapper snapper);
 in [
   "--prefix PATH : ${runtimeDeps}"
 ];
```
