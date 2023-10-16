From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Mon, 16 Oct 2023 15:04:42 +0000
Message-ID: <260903.rc1360817354@nixpkgs.nixlore.dev>
In-Reply-To: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1360817354
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "password/passphrase strength checking and enforcement";
> +    homepage = "https://www.openwall.com/passwdqc/";
> +    license = licenses.bsd0;
> +    maintainers = [ maintainers.simsor ];
> +  };

Not entirely sure that the platforms field should be unix (is macos a supported target?) but it needs to be set.

```suggestion
  meta = with lib; {
    description = "password/passphrase strength checking and enforcement";
    homepage = "https://www.openwall.com/passwdqc/";
    changelog = "https://www.openwall.com/passwdqc/CHANGES";
    license = licenses.bsd0;
    platforms = platforms.unix;
    maintainers = [ maintainers.simsor ];
  };
```
