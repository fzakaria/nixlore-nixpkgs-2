From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailsend-go: init at 1.0.10
Date: Fri, 19 Jan 2024 23:19:19 +0000
Message-ID: <252383.rc1459979263@nixpkgs.nixlore.dev>
In-Reply-To: <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
References: <252383@nixpkgs.nixlore.dev> <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252383#discussion_r1459979263
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailsend-go/default.nix b/pkgs/tools/networking/mailsend-go/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Multi-platform command line tool to send mail via SMTP protocol";
> +    homepage = url;
> +    changelog = "https://raw.githubusercontent.com/${owner}/${pname}/${rev-prefix}${version}/ChangeLog.md";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jsoo1 ];
> +    platforms = platforms.all;

`mainProgram` may be added and there's no need to set `platforms` when `buildGoModule` is being used.

```suggestion
    mainProgram = "mailsend-go";
```
