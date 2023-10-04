From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Wed, 04 Oct 2023 20:29:53 +0000
Message-ID: <257827.c1747593946@nixpkgs.nixlore.dev>
In-Reply-To: <257827@nixpkgs.nixlore.dev>
References: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827#issuecomment-1747593946
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following some digging through the postgres history, I was able to get the original to build using this.

```nix
pg_safeupdate.overrideAttrs (old: {
  buildFlags = [ ''DLSUFFIX=".so"'' ];
});
```

This fixes it the _other_ way, ensuring that the build script creates the `.so` file.

So there are two options; I'm not sure which is preferable, but the same one should be rolled out across all the plugin definitions. I think the right option is to follow the change from postgres, and use the `hostPlatform` shared library extension.
