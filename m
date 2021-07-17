From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 1.0.3 -> 1.0.5
Date: Sat, 17 Jul 2021 20:50:19 +0000
Message-ID: <130474.rc671742252@nixpkgs.nixlore.dev>
In-Reply-To: <130474.patch.f1af4c1d18e1@nixpkgs.nixlore.dev>
References: <130474@nixpkgs.nixlore.dev> <130474.patch.f1af4c1d18e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130474#discussion_r671742252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshuttle/default.nix b/pkgs/tools/security/sshuttle/default.nix
> @@ -10,17 +10,19 @@
> [...]
> +    sha256 = "fd8c691aac2cb80933aae7f94d9d9e271a820efc5c48e73408f1a90da426a1bd";
>    };
>  
>    patches = [ ./sudo.patch ];
>  
>    nativeBuildInputs = [ makeWrapper python3Packages.setuptools-scm ];
>  
> +  propagatedBuildInputs = [ python3Packages.psutil ];

We can fetch https://github.com/sshuttle/sshuttle/commit/c06581cf83fdbf34269a3a3b42daa28b55ae4129 to avoid the extra dependency.
