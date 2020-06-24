From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaxg: Removed unstable from name
Date: Wed, 24 Jun 2020 14:07:09 +0000
Message-ID: <91406.c648842897@nixpkgs.nixlore.dev>
In-Reply-To: <91406@nixpkgs.nixlore.dev>
References: <91406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91406#issuecomment-648842897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change simplifies installing yaxg in a nix environment from nix-env -i yaxg-unstable to just nix-env -i yaxg.

Pretty sure that is already the case, since the `-i` flag expects a pkgname. The version is not part of that. 

```
❯ nix-build -A yaxg-unstable
error: attribute 'yaxg-unstable' in selection path 'yaxg-unstable' not found
❯ nix-build -A yaxg
/nix/store/dfvybj89l9xn4vyvy8v3gmps3l89x8qc-yaxg-unstable-2018-05-03
```

I've seen the unstable prefix in the version attribute whenever there was no tagged release. So I'm not sure this change is actually necessary.
