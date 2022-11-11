From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Fri, 11 Nov 2022 12:08:38 +0000
Message-ID: <200682.rc1020162865@nixpkgs.nixlore.dev>
In-Reply-To: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev> <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#discussion_r1020162865
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -212,7 +213,13 @@ in {
>        };
>  
>        localDomain = lib.mkOption {
> -        description = lib.mdDoc "The domain serving your Mastodon instance.";
> +        description = lib.mdDoc "The domain serving your Mastodon instance. Configure with example.com here to enable pretty @username@example.com style usernames";

```suggestion
        description = lib.mdDoc "The domain serving your Mastodon instance. If webDomain is configured to host the application on a subdomain then enable pretty @username@example.com style usernames on your domain root is possible";
```
