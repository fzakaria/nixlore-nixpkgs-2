From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Wed, 09 Mar 2022 23:28:46 +0000
Message-ID: <162835.rc823182322@nixpkgs.nixlore.dev>
In-Reply-To: <162835.rc820150953@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.rc820150953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r823182322
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  vendorSha256 = "sha256-lNpWXKtnzwySzinNPxAKuaLqweWuS6zz8s2W4xXWlqM=";
> +
> +  # Some tests violates sandbox constraints.
> +  doCheck = false;

You could add a testVersion invocation, if the version is provided (through ldflags):
```nix
  passthru.tests = {
    version = testVersion { package = sq; };
  };
```
