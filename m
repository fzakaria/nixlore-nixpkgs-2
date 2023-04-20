From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vmware-horizon-client shows black screen on connect to remote client
Date: Thu, 20 Apr 2023 14:28:12 +0000
Message-ID: <227262.c1516432522@nixpkgs.nixlore.dev>
In-Reply-To: <227262@nixpkgs.nixlore.dev>
References: <227262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227262#issuecomment-1516432522
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also here is a workaround that will allow you to update in the meantime.
```
nixpkgs.overlays = [
  (final: prev: {
    vmware-horizon-client =
      prev.vmware-horizon-client.override
        { buildFHSEnv = prev.buildFHSEnvChroot; };
  })
];
```
