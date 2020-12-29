From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 29 Dec 2020 03:02:00 +0000
Message-ID: <89787.rc549550880@nixpkgs.nixlore.dev>
In-Reply-To: <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.patch.bbb1f4ac2f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r549550880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +      '';
> +
> +      meta = {
> +        maintainers = [ stdenv.lib.maintainers.MostAwesomeDude ];
> +        homepage = https://relational-pipes.globalcode.info/;
> +        license = stdenv.lib.licenses.gpl3;
> +        description = "An open data format designed for streaming structured data between two processes";
> +      };

```suggestion
      meta = with stdenv.lib; {
        description = "An open data format designed for streaming structured data between two processes";
        homepage = "https://relational-pipes.globalcode.info/";
        license = licenses.gpl3;
        maintainers = with maintainers; [ MostAwesomeDude ];
      };
```
