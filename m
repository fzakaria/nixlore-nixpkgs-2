From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: openFirewall option
Date: Mon, 29 Jan 2024 18:38:05 +0000
Message-ID: <245202.c1915337363@nixpkgs.nixlore.dev>
In-Reply-To: <245202@nixpkgs.nixlore.dev>
References: <245202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245202#issuecomment-1915337363
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, most services that are just plain HTTP do not have an openFirewall option because they don't need one. 

It's a bit difficult to verify this statement, but the inverse is easy to check: searching for `openFirewall` in `man configuration.nix` shows several HTTP services.

So it seems to me that the argument is that paperless _is_ a special case, because it contains more sensitive data than many other services. I'm repeating myself, but I don't think NixOS can/should decide such things. And what if I want to run the reverse proxy on another host/container? Or what about other sensitive services, like samba? It seems rather arbitrary to me to reject this "openFirewall" instance.

I saw one openFirewall option that had a warning ("be careful!"). Maybe we should add that to paperless?
