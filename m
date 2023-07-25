From: "propet" <propet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Tue, 25 Jul 2023 10:02:43 +0000
Message-ID: <243315.rc1273303139@nixpkgs.nixlore.dev>
In-Reply-To: <243315.rc1271573397@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.rc1271573397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1273303139
X-GitHub-Login: propet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
> +    hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
> +  };
> +
> +in
> +
> +buildFHSEnv {
> +  inherit name;

Can't add both "name" and pname+version
```sh
error: assertion '(((pname != null) || (version != null)) -> ((name == null) && (pname != null)))' failed

       at /nix/store/ikxgkyxy4zqzlazj03jshl5rjfd7kxcx-source/pkgs/build-support/build-fhsenv-bubblewrap/default.nix:30:1:

           29|
           30| assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
             | ^
           31|
```

Doing 
```nix
name = "${pname}-${version}";
```
will produce an executable named "kingstvis-3.6.1".
Is that ok?
