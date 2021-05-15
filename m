From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Set_resolveconf_to_localhost_only_when_the_user?= =?utf-8?q?_does_not_specify_any_=E2=80=A6?=
Date: Sat, 15 May 2021 14:42:13 +0000
Message-ID: <122843.c841669191@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843#issuecomment-841669191
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess, this could be added to options.services.{bind,unbound,dnsmasq}.enable.description:

```
   Notice: enabling this also sets the resolver in `/etc/resolv.conf`
   to `127.0.0.1`. To specify `networking.nameservers` yourself, set
   `networking.resolvconf.useLocalResolver = false`.
```

Please let me know if you think that would be helpful to the user.

Personally, I think my patch does exactly that, let the default be 127.0.0.1 unless the user specifies nameservers themselves.

Cheers.
