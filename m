From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nusmv: init at 2.6.0
Date: Tue, 11 Oct 2022 03:09:29 +0000
Message-ID: <195226.rc991775092@nixpkgs.nixlore.dev>
In-Reply-To: <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
References: <195226@nixpkgs.nixlore.dev> <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195226#discussion_r991775092
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/nusmv/default.nix b/pkgs/applications/science/logic/nusmv/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://nusmv.fbk.eu/distrib/NuSMV-${version}-linux64.tar.gz";
> +    sha256 = "1370x2vwjndv9ham5q399nn84hvhm1gj1k7pq576qmh4pi12xc8i";
> +  };
> +
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  installPhase = ''

Almost forgot:

Custom phases should be decorated:

```suggestion
  installPhase = ''
    runHook preInstall

```
