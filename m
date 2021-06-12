From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-power: init at 1.1.16
Date: Sat, 12 Jun 2021 18:58:43 +0000
Message-ID: <126656.rc650423642@nixpkgs.nixlore.dev>
In-Reply-To: <126656.rc650417287@nixpkgs.nixlore.dev>
References: <126656@nixpkgs.nixlore.dev> <126656.rc650417287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126656#discussion_r650423642
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-power/default.nix b/pkgs/os-specific/linux/system76-power/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus libusb1 ];
> +
> +  cargoSha256 = "sha256-YqGr6Qou73gBDgz+S4oNhPQfrv7rkys+xZkgMCQca1M=";
> +
> +  postInstall = ''
> +    install -D -m -0644 data/system76-power.conf $out/etc/dbus-1/system.d/system76-power.conf

Oh, good catch. Gotta admit I borrowed this bit from elsewhere and didn't look as closely as I should have.
I can't find any documentation supporting a minus in that position, so I think it's a mistake too.

Based on a quick experiment it doesn't look like it's setting `000` permissions though:

```
$ touch foo
$ install -D -m -0644 foo bar
$ ls -l | grep bar
-rwsrwsrwt    1 root     root             0 Jun 12 18:53 bar
```

Too lax permissions rather than too strict would explain why I'm able to run this module on my local system without problem!

Will push a fix!
