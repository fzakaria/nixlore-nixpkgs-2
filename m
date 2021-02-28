From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 28 Feb 2021 20:29:15 +0000
Message-ID: <106008.c787517486@nixpkgs.nixlore.dev>
In-Reply-To: <106008@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#issuecomment-787517486
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this for a while. Without upstream navidrome/navidrome#677 getting merged, you need to override `AssertPathExists` in the systemd unit to make this PR work, but otherwise it seems to work. 

If you wanna override it, you need something like:

```
systemd.services.navidrome = {
  unitConfig = {
    AssertPathExists = [ "" ];
  };

  # … rest of the config here
};
```

so I guess what's to be done with this PR depends on what gets done with the upstream PR?
