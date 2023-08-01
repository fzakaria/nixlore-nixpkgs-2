From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsgi: 2.0.21 -> 2.0.22
Date: Tue, 01 Aug 2023 07:55:27 +0000
Message-ID: <246329.rc1280243440@nixpkgs.nixlore.dev>
In-Reply-To: <246329.patch.77829e4496d1@nixpkgs.nixlore.dev>
References: <246329@nixpkgs.nixlore.dev> <246329.patch.77829e4496d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246329#discussion_r1280243440
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -10,90 +17,97 @@
> [...]
> +    ++ lib.optional withSystemd "systemd_logger"
> +    );
>  
>    UWSGI_INCLUDES = lib.optionalString withCap "${libcap.dev}/include";
>  
>    passthru = {
>      inherit python2 python3;
> +    tests.uwsgi = nixoxTests.uwsgi;

```suggestion
    tests.uwsgi = nixosTests.uwsgi;
```
