From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alire: init at 1.2.2
Date: Sat, 22 Jul 2023 08:01:13 +0000
Message-ID: <244743.rc1271265272@nixpkgs.nixlore.dev>
In-Reply-To: <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
References: <244743@nixpkgs.nixlore.dev> <244743.patch.aed9b5f4eebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244743#discussion_r1271265272
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out
> +    cp -r ./bin $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A catalog of ready-to-use Ada/SPARK libraries plus a command-line tool (alr) to obtain, build, and incorporate them into your own projects";
> +    homepage = "https://alire.ada.dev";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
`licenses.gpl3` is deprecated.
Since it is not clearly stated as `GPL3 or later`, it would be better just to say gpl3Only.
