From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Dec 2026 13:18:45 +0000
Message-ID: <552103.c7673012155@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7673012155
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this an overridden package? search.nixos.org shows `stalwart-enterprise` version as 0.15.5, even on unstable

Yes, that's an override, taking `stalwart_1` from `master`, setting `stalwartEnterprise = true;` and adapting some `CARGO_*` env vars to speed up the build.
But the resulting binary is a regular Stalwart 1.2.3 (to be updated to 1.2.4 now) supporting the enterprise entities:
```
/nix/store/72a8yzhpxv225vf0xf2dd517bgqf6jy3-stalwart-enterprise-1.2.3/bin/stalwart --version
1.2.3
```

The override:
```Nix
stalwart-enterprise = (prev.nixpkgs-master.stalwart_1.override { stalwartEnterprise = true; })
.overrideAttrs (old: {
  env = (old.env or { }) // {
    # speed up builds on 12 cores
    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
    CARGO_PROFILE_RELEASE_LTO = "thin";
  };
});
```
