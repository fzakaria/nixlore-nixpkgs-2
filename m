From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Thu, 22 Oct 2020 23:56:14 +0000
Message-ID: <101384.rc510521240@nixpkgs.nixlore.dev>
In-Reply-To: <101384.patch.76cd5444557b@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.patch.76cd5444557b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r510521240
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv among-sus $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~martijnbraam/among-sus";
> +    description = "Among us, but it's a text adventure";
> +    license = stdenv.lib.licenses.agpl3Plus;
> +    maintainers = with maintainers; [ eyjhb ];

> Not sure if this works on Mac OS X as well?
I see no reason why it sholudn't.

You should add the `meta.platforms` attribute.

```suggestion
    maintainers = with maintainers; [ eyjhb ];
    platforms = platforms.unix;
```
