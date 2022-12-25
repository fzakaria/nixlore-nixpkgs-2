From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: fix config validation with hostnames in proxy_pass
Date: Sun, 25 Dec 2022 20:12:14 +0000
Message-ID: <207413.rc1056993819@nixpkgs.nixlore.dev>
In-Reply-To: <207413.patch.6c2d4c7f5107@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev> <207413.patch.6c2d4c7f5107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413#discussion_r1056993819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fakedns/default.nix b/pkgs/tools/networking/fakedns/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256-ZGNZ8pa9loSTDqrx3ra7sRfsDKzJ1Z2UDlsg+qGq9xo=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    cli-formatter
> +    dns-messages
> +  ];
> +  meta = {

```suggestion
  ];

  pythonImportsCheck = [ "fakedns" ];

  meta = {
```
