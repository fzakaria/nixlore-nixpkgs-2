From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Thu, 01 Dec 2022 14:35:18 +0000
Message-ID: <186917.rc1037184045@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.b2da849c1c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r1037184045
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # When updating, always update the git revision (rev) and the version base.
> +  # The version base can be obtained by running src/base/get_version.sh in the kaldi source.
> +  # Only the first three components (major.minor.patch) should be put in here,
> +  # the last one (short git commit hash) will automatically be appended
> +  version_base = "5.5.1046";
> +  rev = "76cd51d44c0a61e3905c35cadb2ec5f54f3e42d1";
> +in
> +stdenv.mkDerivation rec {

Alternately, we might want to override the already existing `kaldi` package (either `src` or `patches`) like in https://github.com/NixOS/nixpkgs/pull/185148/files#diff-a4997bb1585454092e3e7a29bb551970a156f4c7fb1135984c17303027f022e5R10-R32

That way we will not have unnecessary duplication of code that will inevitably get out of sync.
