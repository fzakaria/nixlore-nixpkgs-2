From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescrobbled: init at 0.4.0
Date: Sat, 03 Dec 2022 08:11:08 +0000
Message-ID: <153392.rc1038747690@nixpkgs.nixlore.dev>
In-Reply-To: <153392.rc777701382@nixpkgs.nixlore.dev>
References: <153392@nixpkgs.nixlore.dev> <153392.rc777701382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153392#discussion_r1038747690
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/rescrobbled/default.nix b/pkgs/tools/audio/rescrobbled/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    dbus
> +    openssl
> +  ];
> +
> +  postPatch = ''
> +    # Required for tests.
> +    substituteInPlace src/filter.rs --replace '#!/usr/bin/bash' '#!${runtimeShell}'

agreed this should be
```suggestion
    substituteInPlace src/filter.rs --replace '#!/usr/bin/bash' '#!${bash}/bin/bash'
```
