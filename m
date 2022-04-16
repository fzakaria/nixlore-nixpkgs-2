From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowPhaser: init at 1.1.1
Date: Sat, 16 Apr 2022 16:59:03 +0000
Message-ID: <162097.rc851650034@nixpkgs.nixlore.dev>
In-Reply-To: <162097.rc851565737@nixpkgs.nixlore.dev>
References: <162097@nixpkgs.nixlore.dev> <162097.rc851565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162097#discussion_r851650034
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowPhaser/default.nix b/pkgs/applications/audio/ChowPhaser/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jatinchowdhury18";
> +    repo = "ChowPhaser";
> +    rev = "v${version}";
> +    sha256 = "sha256-9wo7ZFMruG3QNvlpILSvrFh/Sx6J1qnlWc8+aQyS4tQ=";
> +    fetchSubmodules = true;

don't fetch the submodules but package them as separate nix packages so they can be updated, installed etc. independently. but not sure if that's possible or easy here.
