From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx SSL stapling fails when service starts before network is online
Date: Fri, 05 Feb 2021 11:20:23 +0000
Message-ID: <112001.c773972068@nixpkgs.nixlore.dev>
In-Reply-To: <112001@nixpkgs.nixlore.dev>
References: <112001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112001#issuecomment-773972068
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just found [this Nginx ticket](https://trac.nginx.org/nginx/ticket/1305) which was closed as wontfix four years ago :confused:

Both of those reasons make sense to not put `nginx.service` after `network-online.target`. Perhaps we could put `nginx-config-reload.service` after `network-online.target` and `nss-lookup.target`? It's already implicitly after these when using ACME. I don't know how this would best interact with `services.nginx.enableReload`, though.
