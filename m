From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 14:41:08 +0000
Message-ID: <186917.rc946867655@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946770872@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946770872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946867655
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # Only the first three components (major.minor.patch) should be put in here,
> +  # the last one (short git commit hash) will automatically be appended
> +  version_base = "5.5.1046";
> +  rev = "76cd51d44c0a61e3905c35cadb2ec5f54f3e42d1";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "kaldi";
> +  version = "${version_base}-${lib.substring 0 5 rev}";

That separates the version base from the git revision which makes it more likely that an update forgets to update the version base. Also, I think the comment should stay there because it’s not very intuitive to see what exactly `1046` is and how to get that for different (newer) versions.
