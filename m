From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Thu, 03 Mar 2022 21:25:52 +0000
Message-ID: <162093.rc819074659@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc816787646@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc816787646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r819074659
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
> -# Optional Dependencies
> -, openssl ? null, zlib ? null
> -, enableLibEv ? !stdenv.hostPlatform.isWindows, libev ? null
> -, enableCAres ? !stdenv.hostPlatform.isWindows, c-ares ? null
> -, enableHpack ? false, jansson ? null
> +# Optional dependencies
> +, enableApp ? with stdenv.hostPlatform; !isWindows && !isStatic
> +, c-ares ? null, libev ? null, openssl ? null, zlib ? null

> You use the function always with `callPackage`, 

What function?

> so the null defaults never get used there.

So it would just be equivalent one way or the other?

> EDIT: and if your point is just docs, the comment that's there seems a better approach.

Sorry I don't understand this one. What comment?

---

This discussion has been awfully vague for me up to now. I still have no idea what _actual issue_ we are talking about.
And if there is an issue with `? null` in `nghttp2` derivation, why has no one opened a ticket for it or come up with a PR to "solve" it before? Why is this a thing _now_?

My main concern is: I don't want this to stall over something that's bigger than this particular derivation and somewhat out of scope for this PR which is mainly about the version update. There is enough such abandoned PRs lying around the repo.

EDIT: and to clarify, I'm not againt removing `? null` here if there is a rationale for it. I'm just reluctant to take chances at breaking everyone's stdenv.
