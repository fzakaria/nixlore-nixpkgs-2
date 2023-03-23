From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: use tmpfiles rules for repos
Date: Thu, 23 Mar 2023 15:13:53 +0000
Message-ID: <222635.rc1146354498@nixpkgs.nixlore.dev>
In-Reply-To: <222635.rc1145584350@nixpkgs.nixlore.dev>
References: <222635@nixpkgs.nixlore.dev> <222635.rc1145584350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222635#discussion_r1146354498
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -165,19 +165,8 @@ let
> [...]
> -      serviceConfig = {
> -        # The service's only task is to ensure that the specified path exists
> -        Type = "oneshot";
> -      };
> -      wantedBy = [ "multi-user.target" ];
> -    };
> +  mkRepoTmpfilesRule = cfg:
> +    "d ${cfg.path} 0700 ${cfg.user} ${cfg.group}";

L: Uh, don't quite understand what you're doing there, but
```nix
tmpfiles.rules =
let
  testFile = ''
    /tmp/test for
    newlines ' % "
  '';
in
[
  "f '${builtins.replaceStrings [ "%" "\n" "\"" "'" ] [ "%%" "\\n" "\\\"" "\\'" ] testFile}' 0600 root root"
];
```

produces something that `ls` shows as `'test fornnewlines '\'' % "n'`, meanwhile
```sh
touch "/tmp/test
newlines"
```

produces `'test'$'\n''newlines'`. Oh, another thing, we should escape literal backslashes, too (but that's trivial). And maybe `*`? Is `*` even allowed in filenames anyway?

Edit: seems uhm, like it is. We're at `replaceStrings [ "%" "\n" "'" "\\" "*" ] [ "%%" "\\n" "\\'" "\\\\" "\\*" ]` now.
