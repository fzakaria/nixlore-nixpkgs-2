From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Thu, 17 Dec 2020 11:35:21 +0000
Message-ID: <92339.rc545021490@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc544933738@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc544933738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r545021490
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, glib
> +, gtk3
> +, libhandy
> +, webkitgtk
> +, python3
> +}:
> +let
> +  listparser = import ./listparser.nix {

With the passthru, one should be able to:

```nix
self: super: {
  feeds-with-different-listparser = super.feeds.override {
    # No need to use the `passthru` attribute, but it helps the usage be clear
    listparser = super.feeds.passthru.listparser.overrideAttrs(oldAttrs: {
      /* src = ...; */
    });
  };
}
```
