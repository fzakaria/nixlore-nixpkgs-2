From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norouter: init at 0.6.4
Date: Sun, 12 Jun 2022 22:41:15 +0000
Message-ID: <177445.rc895242958@nixpkgs.nixlore.dev>
In-Reply-To: <177445.rc895240340@nixpkgs.nixlore.dev>
References: <177445@nixpkgs.nixlore.dev> <177445.rc895240340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177445#discussion_r895242958
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/norouter/default.nix b/pkgs/tools/networking/norouter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-DZ2kcNV8AzNogAUTaeus4rz9gCFo0wm306jcz/cAj0M=";
> +
> +  subPackages = [ "cmd/norouter" ];
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/norouter --version | grep ${version} > /dev/null

Well, there are upstream integration tests: https://github.com/norouter/norouter/tree/master/integration
But I'm not competent enough to implement them in nixos. I would tend to trust them upstream, though. Not sure if that's an acceptable stance.

What about unit-tests? (like: https://github.com/norouter/norouter/tree/master/cmd/norouter) Wouldn't they be already run by the nixpkgs instrumentation?
