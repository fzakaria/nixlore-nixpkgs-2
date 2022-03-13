From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.vr-reversal: init at 1.1
Date: Sun, 13 Mar 2022 10:12:27 +0000
Message-ID: <161066.rc825424423@nixpkgs.nixlore.dev>
In-Reply-To: <161066.patch.193aa321d7a7@nixpkgs.nixlore.dev>
References: <161066@nixpkgs.nixlore.dev> <161066.patch.193aa321d7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161066#discussion_r825424423
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/vr-reversal.nix b/pkgs/applications/video/mpv/scripts/vr-reversal.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1wn2ngcvn7wcsl3kmj782x5q9130qw951lj6ilrkafp6q6zscpqr";
> +  };
> +
> +  dontBuild = true;
> +
> +  # reset_rot is only available in ffmpeg 5.0, see 5bcc61ce87922ecccaaa0bd303a7e195929859a8
> +  postPatch = lib.optioanlString (lib.versionOlder ffmpeg.version "5.0") ''

`optionanlString`, this can’t even evaluate? oO
