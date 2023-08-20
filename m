From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Sun, 20 Aug 2023 16:41:30 +0000
Message-ID: <238429.rc1299404566@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1299404566
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      cp -r ${contents}/usr/* "$out"
> +      cp "${contents}/${pname}.desktop" "$out/share/applications/"
> +      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +
> +  meta = with lib; {
> +    description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
> +    homepage = "https://github.com/ThaUnknown/miru/";

```suggestion
    homepage = "https://github.com/ThaUnknown/miru";
```
I usually wouldn't bother with this but it's needed for the variable above to work with a `/`
