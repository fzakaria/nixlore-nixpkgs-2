From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Fri, 24 Dec 2021 12:55:10 +0000
Message-ID: <151919.rc775006994@nixpkgs.nixlore.dev>
In-Reply-To: <151919.patch.339a63abbec8@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.patch.339a63abbec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r775006994
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ bash-completion libconfig libusbgx];
> +
> +  meta = {
> +    description = "Linux command line tool for setting up USB gadgets using configfs";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ lheckemann ];
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
  meta = with lib; {
    description = "Linux command line tool for setting up USB gadgets using configfs";
    license = with licenses; [ asl20 ];
    maintainers = with maintainers; [ lheckemann ];
    platforms = platforms.linux;
  };
```
We can mitigate the `lib.` noise be using `with lib;`
