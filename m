From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 02:25:54 +0000
Message-ID: <208333.rc1064072129@nixpkgs.nixlore.dev>
In-Reply-To: <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064072129
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      curl
> +      gnugrep
> +      gnused
> +      iproute2
> +      jq
> +      wireguard-tools
> +    ];
> +    execer = [

```suggestion
    fix.aliases = true; # curl command in an alias
    execer = [
```

This one was also in my diff. Aliases are a bit unfortunate. When they're in a user's actual shell profile, resolving them generally isn't right. In a script, they often should be. 

I guess it might be safer, if a little pickier, if we flip it around: always check the aliases for commands, and require consent for *either* outcome if commands were found in them.
