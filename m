From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix linux url and updater
Date: Mon, 07 Feb 2022 17:21:01 +0000
Message-ID: <158477.c1031719156@nixpkgs.nixlore.dev>
In-Reply-To: <158477@nixpkgs.nixlore.dev>
References: <158477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158477#issuecomment-1031719156
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben 

this is really strange, the url which is logged in your pr review logs, is working fine

```console
> wget https://downloads.slack-edge.com/releases/macos/4.23.0/prod/arm64/Slack-4.23.0-macOS.dmg
--2022-02-07 19:17:44--  https://downloads.slack-edge.com/releases/macos/4.23.0/prod/arm64/Slack-4.23.0-macOS.dmg
Resolving downloads.slack-edge.com (downloads.slack-edge.com)... 52.85.158.107, 52.85.158.35, 52.85.158.87, ...
Connecting to downloads.slack-edge.com (downloads.slack-edge.com)|52.85.158.107|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 88498126 (84M) [application/octet-stream]
Saving to: ‘Slack-4.23.0-macOS.dmg’

Slack-4.23.0-macOS.dmg                  100%[=============================================================================>]  84,40M  6,11MB/s    in 13s

2022-02-07 19:17:58 (6,47 MB/s) - ‘Slack-4.23.0-macOS.dmg’ saved [88498126/88498126]
```

and the integrity fits

```console
nix-prefetch-url https://downloads.slack-edge.com/releases/macos/4.23.0/prod/arm64/Slack-4.23.0-macOS.dmg
path is '/nix/store/x8g6n4wxr7c2fvnfxlwi6kx26snh4mfm-Slack-4.23.0-macOS.dmg'
053psiqysyi7l8pviq0vwvk2azlxcpdrwfa0b99f1h6lbfcf48f3
```

Strange, could this be a region whitelist thing going on?
