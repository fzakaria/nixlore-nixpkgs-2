From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kickstart: init at 0.4.0
Date: Fri, 08 Dec 2023 21:42:16 +0000
Message-ID: <248160.rc1421048969@nixpkgs.nixlore.dev>
In-Reply-To: <248160.patch.136ad2c98f1c@nixpkgs.nixlore.dev>
References: <248160@nixpkgs.nixlore.dev> <248160.patch.136ad2c98f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248160#discussion_r1421048969
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kickstart/package.nix b/pkgs/by-name/ki/kickstart/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      inherit version;
> +      package = kickstart;
> +      command = "kickstart --version";

This function already sources the version to test for from the package. Also `<mainProgram> --version` is the default command

https://github.com/NixOS/nixpkgs/blob/366b54b81097701b05276d1b9b63622c558abe17/pkgs/build-support/testers/default.nix#L59-L61
```suggestion
      package = kickstart;
```
