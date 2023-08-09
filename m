From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy Caddy Config broken (does not serve static files)
Date: Wed, 09 Aug 2023 05:13:34 +0000
Message-ID: <247978.c1670682503@nixpkgs.nixlore.dev>
In-Reply-To: <247978@nixpkgs.nixlore.dev>
References: <247978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247978#issuecomment-1670682503
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the nginx configuration, they just pass through everything that is not a json request to the ui to serve.
How about something like
```
            handle_path /static/* /static/undefined/* {
              root * ${cfg.ui.package}/dist
              file_server
            }
```

we can add missing paths to the end of this if you find any others.
