From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: add nginx option
Date: Wed, 04 Oct 2023 20:27:53 +0000
Message-ID: <255776.c1747591209@nixpkgs.nixlore.dev>
In-Reply-To: <255776@nixpkgs.nixlore.dev>
References: <255776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255776#issuecomment-1747591209
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finaly nginx support. Thanks \o/

I just deployed this to an existing Mediawiki of me, and it basically works pretty well but I think I found a little problem:

When you provide `services.mediawiki.uploadsDir` like e.g. `/srv/mediawiki` you get a location block for the images which looks like this:

```
location /w/images/ {
    alias /srv/mediawiki;
}
```

This will result in all images in the wiki being broken because nginx builds a broken filepaths and you get an error in the log like this `open() "/srv/mediawikid/d7/Header2023.png" failed`

To make images work you need to provide `services.mediawiki.uploadsDir` with a trailing slash like e.g. `/srv/mediawiki/`. With this little change the module works perfectly from what I have seen.

Maybe a little helper like this could help us here?
```
withTrailingSlash = str: if hasSuffix "/" str then str else "${str}/";
```
(taken from services/web-apps/jirafeau.nix)
