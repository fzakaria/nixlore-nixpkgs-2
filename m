From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Fri, 26 Feb 2021 22:39:39 +0000
Message-ID: <113958.c786933279@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-786933279
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to test this today and I've an error in `nextcloud-setup-start` service :
```
Fatal error: Allowed memory size of 536870912 bytes exhausted (tried to allocate 20480 bytes) in /nix/store/j08fjf3yy6hdfvavrhlvd4bixv7hw8zx-nextcloud-21.0.0/lib/private/AppFramework/Utility/SimpleContainer.php on line 133
```

I haven't not much investigating but I found [this](https://github.com/nextcloud/server/issues/25742) : I'll try to set `--define apc.enable_cli=1`.
