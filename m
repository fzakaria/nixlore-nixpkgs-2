From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 08 Jan 2023 19:00:15 +0000
Message-ID: <209192.rc1064187795@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042007@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064187795
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      --replace /usr $out
> +
> +    runHook postFixup
> +  '';
> +
> +  doCheck = true;
> +  checkInputs = [ python3Packages.pytest ];
> +  checkPhase = "make pytest";

I added more tests from upstream to checkPhase

I wanted to follow the upstream workflow, so stuff can be more resilient if they change something. At least that is the intention.
