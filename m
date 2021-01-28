From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Thu, 28 Jan 2021 23:25:15 +0000
Message-ID: <106857.c769465292@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769465292
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah of course, I'm just after reading your config thoroughly. Because you've manually configured your certs through nginx instead of using the builtins (like [services.nginx.virtualHosts.<name>.enableACME](https://search.nixos.org/options?channel=unstable&show=services.nginx.virtualHosts.%3Cname%3E.enableACME&from=0&size=50&sort=relevance&query=nginx.virt)), you have the wrong group configured for access. The fix is simple: Set security.acme.certs.<name>.group to `nginx`, or switch to using the builtins. There's a good example too on [the manual](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-nginx).
