From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sat, 12 Dec 2026 23:38:54 +0000
Message-ID: <584100.rc4901266574@nixpkgs.nixlore.dev>
In-Reply-To: <584100.rc4892369374@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.rc4892369374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4901266574
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix

Question: devpi-server has this:

```
  passthru = {
    # bulk updater uses wrong tag
    skipBulkUpdate = true;
    tests = {
      devpi-server = nixosTests.devpi-server;
      version = testers.testVersion {
        package = devpi-server;
      };
    };
    # devpi uses a monorepo for server, common, client and web
    updateScript = gitUpdater {
      rev-prefix = "server-";
    };
  };
```

Is all that still necessary and if so, is it for the other devi-* packages in order for the updater to work?
