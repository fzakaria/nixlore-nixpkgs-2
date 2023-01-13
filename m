From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Fri, 13 Jan 2023 02:25:57 +0000
Message-ID: <210256.rc1068856005@nixpkgs.nixlore.dev>
In-Reply-To: <210256.r1246814375@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.r1246814375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1068856005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/locate-dominating-file/default.nix b/pkgs/development/tools/locate-dominating-file/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    postPatch = ''
> +      for file in $(find src tests -type f); do
> +        substituteInPlace "$file" --replace "/bin/bash" "${bash}/bin/bash"
> +        substituteInPlace "$file" --replace "#!/usr/bin/env bash" "#!${bash}/bin/bash"
> +      done
> +    '';
> +

As I have understood, bats is only used to test. So, add this:

```suggestion

  checkInputs = [
    (bats.withLibraries (p: [ p.bats-support p.bats-assert ]))
  ];

```
