From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.39
Date: Wed, 25 Jan 2023 11:58:41 +0000
Message-ID: <212339.rc1086549490@nixpkgs.nixlore.dev>
In-Reply-To: <212339.rc1086199015@nixpkgs.nixlore.dev>
References: <212339@nixpkgs.nixlore.dev> <212339.rc1086199015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212339#discussion_r1086549490
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gsocket/default.nix b/pkgs/tools/networking/gsocket/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "gsocket";
> +    rev = "v${version}";
> +    sha256 = "sha256-iSII21X3F4Cb1UqF0aYw23N7CyeTQMmziRioEULx9Zk=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ openssl ];
> +  dontDisableStatic = true;

Good question. I've copied it from the original PR, but it doesn't seem to be required (anymore?). All binaries work when I disabled the static build. Thanks for spotting!
