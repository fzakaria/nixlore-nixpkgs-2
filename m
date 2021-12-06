From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager: init at 0.5.0
Date: Mon, 06 Dec 2021 17:29:10 +0000
Message-ID: <136693.rc763219858@nixpkgs.nixlore.dev>
In-Reply-To: <136693.rc748447520@nixpkgs.nixlore.dev>
References: <136693@nixpkgs.nixlore.dev> <136693.rc748447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136693#discussion_r763219858
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/matrix-alertmanager/default.nix b/pkgs/servers/monitoring/matrix-alertmanager/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +
> +  offlineCache = fetchYarnDeps {
> +    inherit yarnLock;
> +    sha256 = lib.fileContents ./yarn-hash;

I don't see any advantage in doing it that way
