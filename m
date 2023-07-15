From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Sat, 15 Jul 2023 17:17:15 +0000
Message-ID: <237942.rc1264504717@nixpkgs.nixlore.dev>
In-Reply-To: <237942.patch.a9d662ccde34@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev> <237942.patch.a9d662ccde34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#discussion_r1264504717
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/rwedid/default.nix b/pkgs/tools/video/rwedid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    mkdir -p $out/etc/udev/rules.d
> +    echo 'SUBSYSTEM=="i2c-dev",KERNEL=="i2c-[0-9]*", ATTRS{class}=="0x030000", TAG+="uaccess"' > $out/etc/udev/rules.d/60-ddcutil.rules
> +  '';
> +
> +  meta = with lib; {
> +    description = "Read and write EDID data over an I2C bus";
> +    homepage = "https://codeberg.org/ral/rwedid";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    platforms = platforms.linux;
```

Seems to be Linux-only software (as it requires a Linux kernel module).

Edit: and your commit message should be `rwedid: init at 0.3.0` instead of `rwedid: init at 3`, as `version` is `0.3.0` not `3`.
