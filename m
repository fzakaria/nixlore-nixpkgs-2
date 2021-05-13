From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: init at unstable-2021-05-15
Date: Thu, 13 May 2021 21:02:23 +0000
Message-ID: <122885.rc632102591@nixpkgs.nixlore.dev>
In-Reply-To: <122885.patch.db8a884d4b79@nixpkgs.nixlore.dev>
References: <122885@nixpkgs.nixlore.dev> <122885.patch.db8a884d4b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122885#discussion_r632102591
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fancy, colorful MOTD written in bash. Server status at a glance.";
> +    homepage = "https://github.com/bcyran/fancy-motd";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rhoriguchi ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    meta.mainProgram = "motd";
```
(only needed if you merge my other review, as nix currently has a bug that it puts the unstable part to the pname)
