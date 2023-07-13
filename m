From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Thu, 13 Jul 2023 20:58:20 +0000
Message-ID: <243290.rc1263048791@nixpkgs.nixlore.dev>
In-Reply-To: <243290.patch.435f37a824d0@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.patch.435f37a824d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1263048791
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, torchaudio
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "speechbrain";
> +  version = "0.5.14";
> +

Since this repo has a `pyproject.toml` file, can we add:
```
format = "pyproject"
```
and add later in the file:
```
nativeBuildInputs = [
  setuptools
];
```
