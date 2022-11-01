From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:48:26 +0000
Message-ID: <198963.rc1010971472@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1010963769@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1010963769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010971472
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "purpleidea";
> +    repo = pname;
> +    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
> +  };
> +
> +  preBuild = ''

[`buildGoModule`](https://github.com/NixOS/nixpkgs/blob/a01b2b807e7396987d5de08c41c15323c9957e3c/pkgs/build-support/go/module.nix) does not hook `postPatch`; please advise
