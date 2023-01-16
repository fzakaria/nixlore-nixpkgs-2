From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add option for using wtype instead of ydotool
Date: Mon, 16 Jan 2023 23:13:04 +0000
Message-ID: <210083.rc1071624018@nixpkgs.nixlore.dev>
In-Reply-To: <210083.patch.da6ed22319cb@nixpkgs.nixlore.dev>
References: <210083@nixpkgs.nixlore.dev> <210083.patch.da6ed22319cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210083#discussion_r1071624018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -111,6 +111,10 @@ stdenv.mkDerivation rec {
>      # Ensure all dependencies are in PATH
>      wrapProgram $out/bin/pass \
>        --prefix PATH : "${wrapperPath}"
> +  '' + lib.optionalString (ydotool == pkgs.wtype) ''

```suggestion
  '' + lib.optionalString withYdotool ''
```
We should not compare packages here and rather use an input boolean variable.
