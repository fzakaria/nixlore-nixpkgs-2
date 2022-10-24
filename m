From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: replace update script with nix-update
Date: Mon, 24 Oct 2022 01:34:45 +0000
Message-ID: <197439.rc1002816514@nixpkgs.nixlore.dev>
In-Reply-To: <197439.patch.63227b483fb6@nixpkgs.nixlore.dev>
References: <197439@nixpkgs.nixlore.dev> <197439.patch.63227b483fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197439#discussion_r1002816514
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/default.nix b/pkgs/tools/security/oath-toolkit/default.nix
> @@ -19,8 +19,6 @@ in stdenv.mkDerivation rec {
>  
>    configureFlags = lib.optionals stdenv.isDarwin [ "--disable-pam" ];
>  
> -  passthru.updateScript = ./update.sh;

To let `nixpkgs-update` update the package, do this:
```nix
passthru.updateScript = nix-update-script { attrPath = pname; };
```

Which, as the name gives away, uses `nix-update` :)
