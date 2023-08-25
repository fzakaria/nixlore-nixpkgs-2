From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 21:01:57 +0000
Message-ID: <251323.rc1306148692@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305944970@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305944970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1306148692
X-GitHub-Login: saserr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -41,11 +41,18 @@ py.pkgs.buildPythonApplication rec {
> [...]
>      if SECRET_KEY_FILE:
>          with open(SECRET_KEY_FILE, "r") as file:
>              SECRET_KEY = file.readline()
> +
> +    EMAIL_HOST_PASSWORD_FILE = os.getenv("EMAIL_HOST_PASSWORD_FILE")
> +    if EMAIL_HOST_PASSWORD_FILE:
> +        with open(EMAIL_HOST_PASSWORD_FILE, "r") as file:
> +            EMAIL_HOST_PASSWORD = file.readline()

I added support for all variables that hold sensitive information. Please let me know if this looks ok.
