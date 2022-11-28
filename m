From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Mon, 28 Nov 2022 01:57:28 +0000
Message-ID: <198963.rc1033061020@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1033053137@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1033053137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1033061020
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    owner = "purpleidea";
> +    repo = pname;
> +    rev = "d8820fa1855668d9e0f7a7829d9dd0d122b2c5a9";
> +    hash = "sha256-jurZvEtiaTjWeDkmCJDIFlTzR5EVglfoDxkFgOilo8s=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "/usr/bin/env " ""

I have added `bash` as a `nativeBuildInput`, and rebuilt everything with `nixpkgs-review pr 198963` and it finished cleanly.

if this is still not working, I do not know how to debug it further. can you point me to the logs or how to reproduce it locally?
