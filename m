From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Mon, 17 May 2021 04:46:20 +0000
Message-ID: <122287.rc633218480@nixpkgs.nixlore.dev>
In-Reply-To: <122287.patch.90638ca95d34@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev> <122287.patch.90638ca95d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#discussion_r633218480
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18825,11 +18825,7 @@ in
>  
>    mailman-web = with python3.pkgs; toPythonApplication mailman-web;
>  
> -  mastodon = callPackage ../servers/mastodon {
> -    # With nodejs v14 the streaming endpoint breaks. Need migrate to uWebSockets.js or similar.
> -    # https://github.com/tootsuite/mastodon/issues/15184
> -    nodejs-slim = nodejs-slim-12_x;

Isn't that a better variant?
```
  mastodon = callPackage ../servers/mastodon {
    nodejs-slim = nodejs-slim-14_x;
```
