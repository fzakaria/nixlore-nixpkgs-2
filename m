From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Fri, 13 Nov 2020 19:26:23 +0000
Message-ID: <103138.rc523176227@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc521631918@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc521631918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r523176227
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pleroma-otp/default.nix b/pkgs/servers/pleroma-otp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cp -r * $out'';
> +
> +  # Pleroma is using the project's root path (here the store path)
> +  # as its TMPDIR.
> +  # Patching it to move the tmp dir to the actual tmpdir
> +  postFixup = ''
> +    wrapProgram $out/bin/pleroma \
> +      --set-default RELEASE_TMP "/tmp"

Yup, it's safe.

I read the full 3 layers of OTP wrappers to double check :)
