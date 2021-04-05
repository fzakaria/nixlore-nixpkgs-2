From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use http 1.1 in "recommended" proxySettings
Date: Mon, 05 Apr 2021 03:29:28 +0000
Message-ID: <118445.c813161583@nixpkgs.nixlore.dev>
In-Reply-To: <118445@nixpkgs.nixlore.dev>
References: <118445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118445#issuecomment-813161583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I figured that `nginx` used http 2 for almost everything where it can so when I saw this I became curious. I found this post, just in case anyone else was interested in the topic and didn't already know the implications: [stackoverflow.com/questions/36471077/what-does-http-2-mean-for-a-reverse-proxy-server](https://stackoverflow.com/questions/36471077/what-does-http-2-mean-for-a-reverse-proxy-server)

I think this discussion is more about the user facing part if I understand it correct. But this setting is about which protocol nginx uses to talk to the backend server. If we don't use http 1.1 it can't keep the connection open which can improve performance a bit on busy servers. Upstream recommends to set this to 1.1 if you can. I think right now almost everything should support 1.1 and if it doesn't this is a special case the recommended settings do not cover.

https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_http_version
