From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:36:37 +0000
Message-ID: <211341.rc1073299816@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1073299816
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "High-quality network audio streaming";
> +    homepage = "https://sonobus.net/";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = with maintainers; [ PowerUser64 ];
> +    mainProgram = "sonobus";
> +  };

Consider adding the meta attribute `platforms`.
If you want to package it for darwin as well, use:

```suggestion
  platforms  = platforms.unix;
  };
```
