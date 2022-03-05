From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sq: init at 0.15.4
Date: Sat, 05 Mar 2022 19:54:30 +0000
Message-ID: <162835.rc820142139@nixpkgs.nixlore.dev>
In-Reply-To: <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
References: <162835@nixpkgs.nixlore.dev> <162835.patch.9f19ba380e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162835#discussion_r820142139
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sq/default.nix b/pkgs/development/tools/sq/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +
> +  meta = with lib; {
> +    description = "swiss-army knife for data";
> +    homepage = "https://sq.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ raitobezarius ];

You forgot `meta.platforms`.
```suggestion
  meta = with lib; {
    description = "swiss-army knife for data";
    homepage = "https://sq.io/";
    license = licenses.mit;
    platforms = platforms.all;
    maintainers = with maintainers; [ raitobezarius ];
```
It should work on all platforms, right?
