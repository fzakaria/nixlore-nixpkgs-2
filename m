From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Fri, 23 Dec 2022 10:52:14 +0000
Message-ID: <205707.c1363845647@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1363845647
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, the suspicion was right :-)

With the above PR applied, `wire-desktop` logs the following event details:

```
❌  @wireapp/desktop/main [2022-12-23 10:37:57] {
  type: 'Utility',
  reason: 'crashed',
  exitCode: 139,
  serviceName: 'audio.mojom.AudioService',
  name: 'Audio Service'
}
```

… which clearly isn't a gpu rendering crash, at least nothing where reloading the GUI would help much.

It also seems to recover.

A new release with the fix can be found at https://github.com/wireapp/wire-desktop/releases/tag/linux%2F3.30.3018
