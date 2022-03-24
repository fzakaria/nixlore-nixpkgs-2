From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad: init at 2022.1
Date: Thu, 24 Mar 2022 05:51:10 +0000
Message-ID: <157207.rc833938037@nixpkgs.nixlore.dev>
In-Reply-To: <157207.rc832883880@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev> <157207.rc832883880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207#discussion_r833938037
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorSha256 = "qvymWCdJ+GY90W/Fpdp+r1+mTq6O4LyN2Yw/PjKdFm0=";
> +
> +  # XXX: hack to make the ar archive go to the correct place
> +  # This is necessary because passing `-o ...` to `ldflags` does not work
> +  # (this doesn't get communicated everywhere in the chain, apparently, so
> +  # `go` complains that it can't find an `a.out` file).
> +  GOBIN = "${placeholder "out"}/lib";
> +  ldflags = [ "-buildmode=c-archive" ];

I've looked at doing it a couple of times previously but it wasn't a good default to set. Sometimes caused weird issues or outright breakage and was generally just a PITA for the amount of derivations that would need to opt out. Homebrew and a couple of other distros also looked at making it a default but decided against it.

I haven't tried rebuilding all of `nixpkgs` with it since ~~1.16~~ 1.15, once we're on 1.18 (hopefully soon) I'll take another look at it.
