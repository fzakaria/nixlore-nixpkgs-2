From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Thu, 04 May 2023 23:34:19 +0000
Message-ID: <217930.rc1185600895@nixpkgs.nixlore.dev>
In-Reply-To: <217930.patch.f382bf1d802a@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev> <217930.patch.f382bf1d802a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#discussion_r1185600895
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
> @@ -16,7 +16,7 @@ args:
>    # For that to work out of the box, it requires `gnupg` on PATH and
>    # `gpgme` in `LD_LIBRARY_PATH`; we do this below.
>    buildCommand = old.buildCommand + ''
> -    wrapProgram $out/bin/thunderbird \
> +    wrapProgram $out/bin/${browser.binaryName} \

Right now after this PR was merged, `thunderbird-bin` fails to eval because it doesn't have `binaryName`

I don't know why this didn't get caught as an eval error, but maybe this should use `applicationName` like in `pkgs/applications/networking/browsers/firefox/wrapper.nix`?
