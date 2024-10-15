From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.39.20.4 -> 0.39.21.1
Date: Tue, 15 Oct 2024 23:55:25 +0000
Message-ID: <200114.rc1802140386@nixpkgs.nixlore.dev>
In-Reply-To: <200114.patch.677d6f1623b1@nixpkgs.nixlore.dev>
References: <200114@nixpkgs.nixlore.dev> <200114.patch.677d6f1623b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200114#discussion_r1802140386
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
> @@ -138,7 +138,8 @@ in
>            StateDirectory = mkIf defaultStateDir "changedetection-io";
>            StateDirectoryMode = mkIf defaultStateDir "0750";
>            WorkingDirectory = cfg.datastorePath;
> -          Environment = lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
> +          Environment = [ "HIDE_REFERER=true" ]

The `HIDE_REFERER` value set here breaks this app when I run it behind a proxy. I have to override it back to false using the `environmentFile` option.  Otherwise changedetection-io returns an error `The referrer header is missing`:
```
<!doctype html>
<html lang=en>
<title>400 Bad Request</title>
<h1>Bad Request</h1>
<p>The referrer header is missing.</p>
```
