From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osx-cpu-temp: Init at 1.0
Date: Sun, 06 Dec 2020 01:42:16 +0000
Message-ID: <105938.rc536931125@nixpkgs.nixlore.dev>
In-Reply-To: <105938.rc536660495@nixpkgs.nixlore.dev>
References: <105938@nixpkgs.nixlore.dev> <105938.rc536660495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105938#discussion_r536931125
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osx-cpu-temp/default.nix b/pkgs/os-specific/darwin/osx-cpu-temp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.0";
> +
> +  src = fetchFromGitHub rec {
> +    name = "${pname}-source";
> +    owner = "lavoiesl";
> +    repo = pname;
> +    rev = "6ec951be449badcb7fb84676bbc2c521e600e844";  # master as of 2020-12-04
> +    sha256 = "1nlibgr55bpln6jbdf8vqcp0fj9zv9343vflb7s9w0yh33fsbg9d";

I'd rather keep the changed name for `source`, since this at least gives an visual indication in the nix store for what the entry is, rather than just `/nix/store/<somehash>-source`, which is entirely unhelpful.  Unless you know a reason to avoid this?

Happy to drop the comment though, given the suggested change in version string.
