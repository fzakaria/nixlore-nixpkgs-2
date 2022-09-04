From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsons: init at 1.6.3
Date: Sun, 04 Sep 2022 10:34:19 +0000
Message-ID: <189651.rc962289858@nixpkgs.nixlore.dev>
In-Reply-To: <189651.rc962213799@nixpkgs.nixlore.dev>
References: <189651@nixpkgs.nixlore.dev> <189651.rc962213799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189651#discussion_r962289858
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsons/default.nix b/pkgs/development/python-modules/jsons/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "jsons";
> +  version = "1.6.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ramonhagenaars";
> +    repo = "jsons";
> +    rev = "9abbf3a3bd32435ac74bc98c3554ad3c71086036";

We tend to do

```
  rev = "v${version}";
```

in cases like this because it makes things simpler for auto-updaters.
