From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: serve the status page on localhost servers
Date: Tue, 11 Jul 2023 18:35:42 +0000
Message-ID: <228669.c1631311897@nixpkgs.nixlore.dev>
In-Reply-To: <228669@nixpkgs.nixlore.dev>
References: <228669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228669#issuecomment-1631311897
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a workaround / solution for using localhost with vhosts?

Disable the status page option? 🙃

> If not I guess it would be better to revert this PR and/or address the fix in a new way as this could potentially break stuff 🤔

The status page feature will break either way, just under different scenarios. If I had to choose the lesser of two evils, I'd place the status page at the *very* end of the config, after `appendHttpConfig`. Your status page will never work should you use localhost, but at least it won't swallow up all your routes.

I think the guidance here should be to avoid the `statusPage` option and consider adding it yourself to whichever server you like. Or, maybe we could move the option to `virtualHosts.<name>.statusPage` instead?
