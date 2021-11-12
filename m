From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager: init at 0.5.0
Date: Fri, 12 Nov 2021 17:02:59 +0000
Message-ID: <136693.rc748447520@nixpkgs.nixlore.dev>
In-Reply-To: <136693.patch.4c3783cbf52c@nixpkgs.nixlore.dev>
References: <136693@nixpkgs.nixlore.dev> <136693.patch.4c3783cbf52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136693#discussion_r748447520
X-GitHub-Login: SuperSandro2000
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

```suggestion
    sha256 = "1yvcm0prk8lxljlnww42pdgzdjdhljkih94hqb0x4cikd2cqgjmp"
```
it should be pretty easy to write a sed to inject that. Do you need help with that?
