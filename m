From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescrobbled: init at 0.4.0
Date: Mon, 03 Jan 2022 20:59:34 +0000
Message-ID: <153392.rc777701382@nixpkgs.nixlore.dev>
In-Reply-To: <153392.patch.bd33b3a467c2@nixpkgs.nixlore.dev>
References: <153392@nixpkgs.nixlore.dev> <153392.patch.bd33b3a467c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153392#discussion_r777701382
X-GitHub-Login: legendofmiracles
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

Using runtimeShell in tests - which are run at build time - feels a bit awkward.. I don't think it's very important but maybe `stdenv.shell` or just plain `${bash}/bin/bash`
