From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Sat, 24 Apr 2021 10:31:43 +0000
Message-ID: <120084.rc619641421@nixpkgs.nixlore.dev>
In-Reply-To: <120084.rc618906236@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.rc618906236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r619641421
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hunter";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "06kellyjac";
> +    repo = "hunter";
> +    rev = "2484f0db580bed1972fd5000e1e949a4082d2f01";

The commits ([this](https://github.com/06kellyjac/hunter/commit/a5943578e1ee679c8bc51b0e686c6dddcf74da2a) and [this](https://github.com/06kellyjac/hunter/commit/1b8de9248312878358afaf1dac569ebbccc4321a)) don't get patched as expected *on top* of the 1.3.5 version. They're based on the latest commit, which is more than 70 commits ahead of 1.3.5. I guess I should switch the version to the latest commit as well then, and change the version to `2020-05-25-unstable`.
What do you think @SuperSandro2000 ?
