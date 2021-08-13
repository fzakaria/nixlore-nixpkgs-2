From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Fri, 13 Aug 2021 05:15:32 +0000
Message-ID: <128154.c898197296@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-898197296
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only had a quick look, but would you mind testing with something else than nginx ? (just to see if the problem would come from there).

I use caddy a lot, could you test with a simple config ?
```
  services.caddy = {
    enable = true;
    email = "your_email@example.com";
    config = ''
      example.com www.example.com {
        reverse_proxy 127.0.0.1:REPLACE_WITH_CORRECT_PORT
      }
```
(you just need to replace the port, domain name and email address.)
Caddy should be a fairly transparent exposure of the local service.
I would completely understand if you don't want to try something different to what you already know.
