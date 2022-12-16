From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Fri, 16 Dec 2022 04:54:00 +0000
Message-ID: <206286.rc1050370736@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1050370736
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
> -    os_majorver="''${VERSION_ID%%.*}"
> -    os_minorver="''${VERSION_ID#*.}"
> -    os_uname="$(uname -r)"
> -    os_name="$PRETTY_NAME"
> -    EOF
> -    EOS
> -    chmod 0755 "$out/bin/xe-linux-distribution"
> +    install -Dt $out/bin build/stage/usr/{,s}bin/*

there seems to be stuff in etc as well, should we install that too?
