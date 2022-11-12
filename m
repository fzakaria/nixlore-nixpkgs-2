From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Sat, 12 Nov 2022 00:29:02 +0000
Message-ID: <200434.rc1020623179@nixpkgs.nixlore.dev>
In-Reply-To: <200434.rc1019705954@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev> <200434.rc1019705954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#discussion_r1020623179
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "replydev";
> +    repo = "cotp";
> +    rev = "v${version}";
> +    sha256 = "sha256-SbS+ch7/45kZb49jW2mnRWQruLrfrNfeZFqEPHQKGUg=";
> +  };
> +
> +  cargoSha256 = "sha256-2lIR3K4/hr4XSmNGFd/dhwoFOtEB9KSnUrZkcaCyc9k=";

I think this changes was what made the evaluation fail (complained about `shaHash`). Reverting to previous state to confirm.
