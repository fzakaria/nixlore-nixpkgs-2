From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sun, 16 Apr 2023 02:46:56 +0000
Message-ID: <224564.rc1167683234@nixpkgs.nixlore.dev>
In-Reply-To: <224564.rc1167632120@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.rc1167632120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1167683234
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, enableDynarec ? with stdenv; isx86_32 || isx86_64 || isAarch64 || isAarch32
> +, enableNewDynarec ? with stdenv; enableDynarec && (isAarch64 || isAarch32)
> +, enableFluidsynth ? true
> +, enableRtMidi ? true
> +, enableVncRenderer ? false
> +, enableMinitrace ? false
> +, enableGdbStub ? false
> +, unfreeEnableDiscord ? false

Sorry, I was genuinely unsure where to draw the line, so I just included all of the configurable options. I've removed most of the options and just kept the ones that are less trivial.
