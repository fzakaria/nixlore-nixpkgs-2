From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Wed, 11 May 2022 14:54:31 +0000
Message-ID: <172373.rc870417933@nixpkgs.nixlore.dev>
In-Reply-To: <172373.rc870023002@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.rc870023002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r870417933
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-FvQwibm6F10l9/U3RnNTGu+C2JjHOwbv62VxXAfI7/s=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 tinystatus $out/bin/tinystatus
> +    wrapProgram $out/bin/tinystatus \
> +      --set PATH "${lib.makeBinPath [stdenvNoCC curl netcat unixtools.ping coreutils mktemp findutils gnugrep]}"

The script fails to execute unless you have all of these.
```
❯ ./result/bin/tinystatus
/nix/store/hsgkck9biyv3idjgnpbc1ahbf3r1zzgx-tinystatus-unstable-2021-07-09/bin/.tinystatus-wrapped: line 6: mktemp: command not found
/nix/store/hsgkck9biyv3idjgnpbc1ahbf3r1zzgx-tinystatus-unstable-2021-07-09/bin/.tinystatus-wrapped: line 59: mkdir: command not found
nix/store/aw5bx76sgrgq4ryyfi2g3k272pg434zw-tinystatus-unstable-2021-07-09/bin/.tinystatus-wrapped: line 89: grep: command not found
/nix/store/aw5bx76sgrgq4ryyfi2g3k272pg434zw-tinystatus-unstable-2021-07-09/bin/.tinystatus-wrapped: line 90: [: : integer expression expe
```

Although, yes, the stdenvNoCC was left in by mistake.
