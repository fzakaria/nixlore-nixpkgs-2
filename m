From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 19:25:33 +0000
Message-ID: <94610.c674567118@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674567118
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm surprised that this PR caused changes here. Could you post the shell commands to reproduce after deployment? I'm assuming something like:

```
slapadd -F /etc/openldap/slapd.d -n0 -l ./config.ldif.txt
slaptest -u -F /etc/openldap/slapd.d
```

Anything else? Are you using a `declarativeContents`?

Could you try loading your schema with `extraConfig` (i.e. `include /path/to/my/mySchema.schema`)? The conversion using `slaptest` should handle this.
