From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Allow using lego's built-in web server
Date: Wed, 02 Jun 2021 01:26:36 +0000
Message-ID: <125256.rc643587704@nixpkgs.nixlore.dev>
In-Reply-To: <125256.rc643575196@nixpkgs.nixlore.dev>
References: <125256@nixpkgs.nixlore.dev> <125256.rc643575196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125256#discussion_r643587704
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -268,6 +269,8 @@ let
>              ${data.postRun}
>            fi
>          '');
> +      } // optionalAttrs (!useDns && data.webroot == null) {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

> Our implementation of the HTTP-01 challenge follows redirects, up to 10 redirects deep. It only accepts redirects to “http:” or “https:”, and only to ports 80 or 443.

(https://letsencrypt.org/docs/challenge-types/)

So it's basically reverse proxying lego (requires local networking) or serving a static directory (requires file/directory permissions), got it. Guess we should expose the http.port as an option then, given that it would default to `:80` and that likely wouldn't work with other webservers in place.

```
    --http.port value            Set the port and interface to use for HTTP based challenges to listen on.Supported: interface:port or :port. (default: ":80")
```
