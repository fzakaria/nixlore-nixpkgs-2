From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Thu, 28 Jan 2021 23:40:46 +0000
Message-ID: <106857.c769471296@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769471296
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah of course, I'm just after reading your config thoroughly. Because you've manually configured your certs through nginx instead of using the builtins (like [services.nginx.virtualHosts..enableACME](https://search.nixos.org/options?channel=unstable&show=services.nginx.virtualHosts.%3Cname%3E.enableACME&from=0&size=50&sort=relevance&query=nginx.virt)), you have the wrong group configured for access. The fix is simple: Set security.acme.certs..group to `nginx`, or switch to using the builtins. There's a good example too on [the manual](https://nixos.org/manual/nixos/stable/index.html#module-security-acme-nginx).

Following your suggestion, now the folders all have owner/group set to `acme`/`nginx`. I get a time-out error now instead of 403.

Also, the configuration option `security.acme.certs.<name>.group` is listed in the manual. There is no hint, though, that the default isn't sufficient. The example that explicitly uses `nginx` does not set the option, either.

Instead it says

      # /var/lib/acme/.challenges must be writable by the ACME user
      # and readable by the Nginx user.
      # By default, this is the case.

Also, permissions are set to 754 throughout for all the folders mentioned above.
