From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swego: init at 0.7
Date: Sat, 23 Jan 2021 21:28:38 +0000
Message-ID: <108106.rc563201593@nixpkgs.nixlore.dev>
In-Reply-To: <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
References: <108106@nixpkgs.nixlore.dev> <108106.patch.79a93b5bb589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108106#discussion_r563201593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/swego/default.nix b/pkgs/servers/swego/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      Swiss army knife Webserver in Golang. Similar to the Python
> +      SimpleHTTPServer but with many features.
> +    '';
> +    homepage = "https://github.com/nodauf/Swego";
> +    license = with licenses; [ gpl2Only ];
> +    maintainers = with maintainers; [ fab ];
> +    # There is an issue with darwin
> +    broken = !stdenv.isDarwin;

```suggestion
    broken = stdenv.isDarwin;
```

Otherwise you would mark it as broken on every platform except darwin.
