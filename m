From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:34:31 +0000
Message-ID: <131110.rc676663012@nixpkgs.nixlore.dev>
In-Reply-To: <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676663012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "yt-dlp";
> +    rev = version;
> +    sha256 = "ziOW52LJUBe0j7ru8GYgiUCE6YJeBTTjm+H6W8EZjuY=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +  buildInputs = [ zip ] ++ lib.optional generateManPage pandoc;
> +  propagatedBuildInputs = [ websockets mutagen ] ++ lib.optional hlsEncryptedSupport pycryptodome;

```suggestion
  buildInputs = [ zip ]
    ++ lib.optional generateManPage pandoc;
  propagatedBuildInputs = [ websockets mutagen ]
    ++ lib.optional hlsEncryptedSupport pycryptodome;
```
