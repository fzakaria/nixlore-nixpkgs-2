From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 15:44:19 +0000
Message-ID: <175335.rc885804327@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885714443@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885714443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r885804327
X-GitHub-Login: wyndon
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

After a little digging, it seems I can specify the git version by adding a cmake flag :
```nix
cmakeFlags = [
  "-DGIT_VERSION=hash"
];
```
Now, how would I go about specifying the version automatically ?
