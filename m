From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Tue, 21 Feb 2023 20:33:06 +0000
Message-ID: <217536.c1439056364@nixpkgs.nixlore.dev>
In-Reply-To: <217536@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#issuecomment-1439056364
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping @winterqt!

There is just one catch, I feel like most Caddy users aren't really aware of

Excerpt from [the docs](https://caddyserver.com/docs/caddyfile/options#grace-period):

> ##### `grace_period`[🔗](https://caddyserver.com/docs/caddyfile/options#grace-period "Direct link")
> 
> Defines the grace period for shutting down HTTP servers during config changes. During the grace period, no new connections are accepted, idle connections are closed, and active connections are impatiently waited upon to finish their requests. If clients do not finish their requests within the grace period, the server will be forcefully terminated to allow the reload to complete and free up resources. By default, no grace period is set.

Meaning, the reload might last virtually indefinitely.
So a user might switch to a new NixOS config, but won't see their changes (or let the switch hang indefinitely).

Suggesting setting a value for `grace_period` might make sense, but I am not sure :thinking:
