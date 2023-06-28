From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: remove default attachment-cache-dir
Date: Wed, 28 Jun 2023 23:18:34 +0000
Message-ID: <240160.c1612230494@nixpkgs.nixlore.dev>
In-Reply-To: <240160@nixpkgs.nixlore.dev>
References: <240160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240160#issuecomment-1612230494
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

happy to do damage control.
we have to have at minimum to your PR
```
      ] ++ lib.optional (cfg.settings.attachment-cache-dir != null && (lib.hasPrefix "/var/lib/ntfy-sh" cfg.settings.attachment-cache-dir)) "d ${cfg.settings.attachment-cache-dir} 0700 ${cfg.user} ${cfg.group} - -";
```
because otherwise if someone does start an instance with attachment-cache-dir set, it won't work at all.
if you can add that, I'm happy to test it as well locally, I will make a follow up PR with the other changes I've talked about.
