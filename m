From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Allow using lego's built-in web server
Date: Wed, 02 Jun 2021 01:37:07 +0000
Message-ID: <125256.rc643591076@nixpkgs.nixlore.dev>
In-Reply-To: <125256.rc643575196@nixpkgs.nixlore.dev>
References: <125256@nixpkgs.nixlore.dev> <125256.rc643575196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125256#discussion_r643591076
X-GitHub-Login: deviant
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

Sounds reasonable. What about `--http.proxy-header`? I'm not super familiar with proxying, so I don't know if this is necessary:

> Validate against this HTTP header when solving HTTP based challenges behind a reverse proxy. (default: "Host")


Additionally, we should probably try to make the challenge configuration a bit less brittle in the future, given that they're not mutually exclusive:

```
   --http                       Use the HTTP challenge to solve challenges. Can be mixed with other types of challenges.
   --tls                        Use the TLS challenge to solve challenges. Can be mixed with other types of challenges.
   --dns value                  Solve a DNS challenge using the specified provider. Can be mixed with other types of challenges. Run 'lego dnshelp' for help on usage.
```

(but that's something that belongs in another issue)
