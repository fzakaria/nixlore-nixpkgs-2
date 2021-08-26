From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Thu, 26 Aug 2021 11:45:21 +0000
Message-ID: <135778.rc696550817@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r696550817
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  passAsFile = [ "apolloSchema" ];
> +  patches = [ ./patches/disable-dynamic-schema-fetching.patch ];
> +
> +  # Disable tests for now
> +  doCheck = false;
> +
> +  # Turn off features that depend on v8 which tries to download a bunch of stuff
> +  cargoBuildFlags = ["--no-default-features"];

```suggestion
  cargoBuildFlags = [ "--no-default-features" ];
```
