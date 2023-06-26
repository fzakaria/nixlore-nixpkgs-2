From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 26 Jun 2023 13:47:52 +0000
Message-ID: <236655.c1607509677@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1607509677
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem is actually because of how GDM handles `XAUTHORITY`

Look closely at the log output here:
```
Authorization required, but no authorization protocol specified
qt.qpa.xcb: could not connect to display :0
```

Make sure to bind `$XAUTHORITY` (or `$HOME/.Xauthority`) into the sandbox as well.
