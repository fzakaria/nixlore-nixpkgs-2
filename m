From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 16:29:12 +0000
Message-ID: <221814.rc1141048980@nixpkgs.nixlore.dev>
In-Reply-To: <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev> <221814.patch.250c4c441462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#discussion_r1141048980
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rtl-wmbus/default.nix b/pkgs/applications/radio/rtl-wmbus/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Software defined receiver for Wireless M-Bus with RTL-SDR";
> +    homepage = "https://github.com/xaelsouth/rtl-wmbus";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ snicket2100 ];
> +    platforms = platforms.unix;

`nix run` fails to run this because it's looking for a binary named `rtl-wmbus`, but it builds`rtl_wmbus` instead.

Tried it with:
```
nix run 'github:nixos/nixpkgs?ref=refs/pull/221814/head#rtl-wmbus'
```

You can add a [mainProgram](https://nixos.org/manual/nixpkgs/stable/#var-meta-mainProgram) attribute to fix that.

```suggestion
    mainProgram = "rtl_wmbus";
    maintainers = with maintainers; [ snicket2100 ];
    platforms = platforms.unix;
```
