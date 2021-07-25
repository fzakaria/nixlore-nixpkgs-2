From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Sun, 25 Jul 2021 17:36:32 +0000
Message-ID: <131103.rc676179137@nixpkgs.nixlore.dev>
In-Reply-To: <131103.rc675109869@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.rc675109869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r676179137
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "Orange-OpenSource";
> +    repo = "hurl";
> +    rev = version;
> +    sha256 = "0hbyqj794pvvfrg6jgz63mih73bnmnvgmwbv705c2238w7wsgk9w";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Upstream added the `Cargo.lock` file after the 1.2.0 was tagged and released. If a later commit is use then it's parts of the source.  

```nix
rustPlatform.buildRustPackage rec {
  pname = "hurl";
  version = "unstable-2021-07-25";

  src = fetchFromGitHub {
    owner = "Orange-OpenSource";
    repo = "hurl";
    rev = "a6fd63419170935db25fb384bf980f663184ef3d";
    sha256 = "xxx";
  };
```
