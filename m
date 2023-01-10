From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Tue, 10 Jan 2023 22:10:17 +0000
Message-ID: <210102.rc1066395160@nixpkgs.nixlore.dev>
In-Reply-To: <210102@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1066395160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/default.nix b/pkgs/build-support/fake-uname/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  # is a common thing to do.
> +  modDirVersion = if modDirVersion != "" then modDirVersion else "unknown";
> +
> +  meta = with lib; {
> +    description = "Print certain system information (hardcoded with NixOS values)";
> +    license = [ licenses.mit ];
> +    maintainers = with maintainers; [ artturin ];
> +    platforms = platforms.unix;

```suggestion
    platforms = platforms.all;
```
