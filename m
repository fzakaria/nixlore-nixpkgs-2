From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.0; iso639-lang: init at 2.1.0
Date: Thu, 31 Oct 2024 09:40:21 +0000
Message-ID: <248245.rc1824156960@nixpkgs.nixlore.dev>
In-Reply-To: <248245.patch.fdefba1ff809@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev> <248245.patch.fdefba1ff809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245#discussion_r1824156960
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/odmpy/default.nix b/pkgs/tools/misc/odmpy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # pytests try some downloads; will fail in build sandbox
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ping/odmpy";
> +    description = "A simple command line manager for OverDrive/Libby loans";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ gdinh ];

```suggestion
  meta = {
    homepage = "https://github.com/ping/odmpy";
    description = "A simple command line manager for OverDrive/Libby loans";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ gdinh ];
```
