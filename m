From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: init at 0.1.4
Date: Sun, 26 Feb 2023 14:33:24 +0000
Message-ID: <218429.rc1118096472@nixpkgs.nixlore.dev>
In-Reply-To: <218429.patch.4af3342a93d3@nixpkgs.nixlore.dev>
References: <218429@nixpkgs.nixlore.dev> <218429.patch.4af3342a93d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218429#discussion_r1118096472
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/speedtest-rs/default.nix b/pkgs/tools/networking/speedtest-rs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "speedtest-rs";
> +  version = "0.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "nelsonjchen";
> +    repo = pname;
> +    rev = "v${version}";

Sometime the automated update processes are running into issue if a tag/branch confusion is present.

```suggestion
    rev = "refs/tags/v${version}";
```
