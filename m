From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Sat, 14 Nov 2020 12:38:43 +0000
Message-ID: <103461.rc523415548@nixpkgs.nixlore.dev>
In-Reply-To: <103461.rc523397786@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev> <103461.rc523397786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#discussion_r523415548
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,17 +1,19 @@
> [...]
> +  version = "unstable-2020-11-13";
>  
>    src = fetchFromGitHub {
>      owner = "PCSX2";
>      repo = "pcsx2";
> -    rev = "7e2ccd64e8e6049b6059141e8767037463421c33";
> -    sha256 = "0c7m74ch68p4y9xlld34a9r38kb2py6wlkg4vranc6dicxvi1b3r";
> +    fetchSubmodules = true;

One is gtest, which we don't need since we aren't building any tests. The other is xz, which is already packaged in nixpkgs.
The line should be removed and xz added to `buildInputs`.
I already built and tested pcsx2 with those changes.
