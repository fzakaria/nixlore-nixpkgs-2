From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 03:17:20 +0000
Message-ID: <208333.rc1064075710@nixpkgs.nixlore.dev>
In-Reply-To: <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064075710
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm 755 wgnord -t $out/bin/
> +    install -Dm 644 countries.txt -t $out/share/
> +    install -Dm 644 countries_iso31662.txt -t $out/share/
> +  '';
> +
> +  solutions.default = {
> +    scripts = [ "bin/wgnord" ];
> +    interpreter = "${bash}/bin/bash";

```suggestion
    interpreter = "${bash}/bin/sh";
```

I'm not sure if this one's meaningful, but I did notice that wgnord uses a /bin/sh shebang:
https://github.com/phirecc/wgnord/blob/79c4754f9564e6e8e6a3723d2d37d08b67abd2ea/wgnord#L1
