From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 19:25:39 +0000
Message-ID: <193033.c1262718320@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#issuecomment-1262718320
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably off-topic, but I was actually thinking about `systemToDotnetRid`.  If you look how it's used in ryujinx:

```nix
  dotnetRestoreFlags = [ "--runtime ${dotnetCorePackages.sdk_6_0.systemToDotnetRid stdenvNoCC.targetPlatform.system}" ];
```

There's no relation to the sdk used by `buildDotnetModule`.  Maybe we should just put it in `dotnetCorePackages` instead of the sdk?

I'll do something in another PR for this.
