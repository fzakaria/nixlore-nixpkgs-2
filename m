From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tran: init at 0.1.43
Date: Sun, 16 Oct 2022 15:23:34 +0000
Message-ID: <196252.rc996455753@nixpkgs.nixlore.dev>
In-Reply-To: <196252.patch.bdd3a9a26d7f@nixpkgs.nixlore.dev>
References: <196252@nixpkgs.nixlore.dev> <196252.patch.bdd3a9a26d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196252#discussion_r996455753
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tran/default.nix b/pkgs/tools/networking/tran/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-qp4g1ZLRIIz0CZ/Zey354g0j9ePE4pGb82IivLezU7s=";
> +  };
> +
> +  vendorSha256 = "sha256-JmRTI5ZBSFULfI+ki3hI8TPaS6IVP9D14r4DwK/nx1Y=";
> +
> +  subPackages = [ "." ];
> +

The version is not set in the output

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-196252]$ ./results/tran/bin/tran version
tran version  
```

Could you try to set the version through [LDFLAGS](https://github.com/abdfnx/tran/blob/main/Makefile#L8)? Something like the example below could help.

```bash
  ldflags = [
    "-w"
    "-s"
    "-X main.version=v${version}"
  ];
```
