From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 19:47:59 +0000
Message-ID: <175335.rc886072925@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885714443@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885714443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r886072925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "lokinet";
> +    rev = "v${version}";
> +    sha256 = "AaGsRg9S9Cng9emI/mN09QSOIRbE+x3916clWAwLnRs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  fakegit = writeShellScriptBin "git" "echo ${githash}";
> +

That following is good enough for us and doesn't involve any extra work when updating.

```nix
cmakeFlags = [
  "-DGIT_VERSION=v${version}"
];
```
