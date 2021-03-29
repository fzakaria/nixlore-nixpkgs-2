From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: init at 1.3.6
Date: Mon, 29 Mar 2021 07:23:45 +0000
Message-ID: <117893.rc603064230@nixpkgs.nixlore.dev>
In-Reply-To: <117893.patch.f46c4f512403@nixpkgs.nixlore.dev>
References: <117893@nixpkgs.nixlore.dev> <117893.patch.f46c4f512403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117893#discussion_r603064230
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -0,0 +1,52 @@
> [...]
> +    (fetchpatch {
> +      name = "dont-require-config-in-etc.patch";
> +      url = "https://github.com/evilsocket/opensnitch/commit/8a3f63f36aa92658217bbbf46d39e6d20b2c0791.patch";
> +      sha256 = "sha256-WkwjKTQZppR0nqvRO4xiQoKZ307NvuUwoRx+boIpuTg=";
> +    })
> +  ];
> +
> +  sourceRoot = "source/daemon";

`patchFlags` can be dropped with this change.

```suggestion
  modRoot = "daemon";
```
