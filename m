From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init at 1.1.8
Date: Wed, 19 Jul 2023 06:19:25 +0000
Message-ID: <243556.rc1267589112@nixpkgs.nixlore.dev>
In-Reply-To: <243556.rc1265309761@nixpkgs.nixlore.dev>
References: <243556@nixpkgs.nixlore.dev> <243556.rc1265309761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243556#discussion_r1267589112
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rustdesk-server/default.nix b/pkgs/servers/rustdesk-server/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rustdesk";
> +    repo = "rustdesk-server";
> +    rev = version;
> +    hash = "sha256-KzIylbPe+YN513UNFuisvDAIe4kICGYDUrfURDOw/no=";
> +  };
> +
> +  cargoLock = {

@dasJ I can confirm @gaelreyrol statement here, tried to build it by specifying the `cargoSha256` and the build fails with the following:

```
last 10 log lines:
       > building
       > source = "git+https://github.com/open-trade/async-speed-limit#f89f702ae01d4016429543d2f0dda1086157e420"
       > source = "git+https://github.com/open-trade/confy#630cc28a396cb7d01eefdd9f3824486fe4d8554b"
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
```

Looks like the **rustdesk** application is also using hashes for the git deps, see most recent [commit](https://github.com/NixOS/nixpkgs/commit/cf3c4da2ea84369ba2bdc8c412de01ddcb91d75c).
