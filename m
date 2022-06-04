From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bluewalker: init at 0.3.0
Date: Sat, 04 Jun 2022 14:19:20 +0000
Message-ID: <176242.rc889548470@nixpkgs.nixlore.dev>
In-Reply-To: <176242.patch.60e0a52f11fa@nixpkgs.nixlore.dev>
References: <176242@nixpkgs.nixlore.dev> <176242.patch.60e0a52f11fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176242#discussion_r889548470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluewalker/default.nix b/pkgs/tools/bluetooth/bluewalker/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorSha256 = "189qs6vmx63vwsjmc4qgf1y8xjsi7x6l1f5c3kd8j8jnagl26z4h";
> +
> +  ldflags = [ # omit some things for a smaller binary
> +    "-w" # omit the DWARF symbol table
> +    "-s" # omit symbol table and debug info
> +  ];

Most Go developers and package maintainers are familiar with those flags.

```suggestion
  ldflags = [
    "-w"
    "-s"
  ];
```
