From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microbin: add service
Date: Sun, 24 Sep 2023 11:10:19 +0000
Message-ID: <251996.c1732546900@nixpkgs.nixlore.dev>
In-Reply-To: <251996@nixpkgs.nixlore.dev>
References: <251996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251996#issuecomment-1732546900
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's a particular reason to get rid of the env file. I didn't know `EnvironmentFile` could be repeated, but since it can be, this isn't in the way of user overrides.

If you *wanted* to, I think you could eat your cake and have it too by doing something like this:

```nix
Environment = lib.mapAttrs (_: val: 
  if lib.isBool val
  then lib.boolToString val
  else toString val;
) cfg.settings;
```

I have two nits:
- Some of the systemd hardening options you set are implied by `DynamicUser`, and therefore superfluous, but this isn't harmful.
- Maybe add a note to the settings description pointing users to the secrets option, to make sure nobody puts secrets in `settings`: https://github.com/NixOS/nixpkgs/pull/251996/files#diff-c68102ca921100d399d2be2f558f21d33f74a81559d2366003087365f4fe0e80R36

Otherwise lgtm!
