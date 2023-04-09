From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Sun, 09 Apr 2023 17:11:40 +0000
Message-ID: <224654.rc1161315418@nixpkgs.nixlore.dev>
In-Reply-To: <224654.rc1161311749@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev> <224654.rc1161311749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#discussion_r1161315418
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -111,6 +111,30 @@ let
> [...]
> +        + optionalString (gzip == 1) "gzip "
> +        + optionalString (gzip != 1 && gzip != null) "gzip=${toString gzip} "
> +        + optionalString (buffer != null && flush != null) "flush=${flush} "
> +        + ";"
> +      );
> +
> +  errorLogString = { file, logLevel, stderr ? [], ... }:
> +    (if stderr then "

This is a record of string. Example resulat ing nginx.conf:
```
 server {
    listen 0.0.0.0:80 ;
    server_name example.com ;
    error_log stderr;
```
From nginx documentation:
`
The first parameter defines a file that will store the log. The special value stderr selects the standard error file.
`
