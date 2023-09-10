From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airscan: init at 0.3
Date: Sun, 10 Sep 2023 10:34:01 +0000
Message-ID: <254368.rc1320742588@nixpkgs.nixlore.dev>
In-Reply-To: <254368.patch.2c3cc38221e1@nixpkgs.nixlore.dev>
References: <254368@nixpkgs.nixlore.dev> <254368.patch.2c3cc38221e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254368#discussion_r1320742588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airscan/package.nix b/pkgs/by-name/ai/airscan/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "airscan";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "stapelberg";
> +    repo = pname;
> +    rev = "v${version}";

Will help to avoid branch/tag confusion. Happens from time to time.

```suggestion
    rev = "refs/tags/v${version}";
```
