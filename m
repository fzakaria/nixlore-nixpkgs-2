From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Thu, 04 Sep 2025 08:18:13 +0000
Message-ID: <200864.c3252459088@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-3252459088
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shawn8901 Did you manage to migrate a `/nix` zfs dataset  to a new dataset with those options set? It seems straightforward to make a new dataset with those options, then send/recv into it from the existing one.

However its not clear to me how to swap to that nix store when nix itself manages the mountpoint:

```
  fileSystems."/nix" = {
    device = "rpool/encrypted/local/nix";
    fsType = "zfs";
    neededForBoot = true;
  };
```

Any advice on how to go about switching to the new nix store?
