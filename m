From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Thu, 30 Mar 2023 07:16:50 +0000
Message-ID: <222916.c1489813272@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#issuecomment-1489813272
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm missing as well: the ability to move the logs as per [Advanced logging](https://prosody.im/doc/advanced_logging). Currently I'm using

```lua
log = {
    { levels = { min = "error" }, to = "file", filename = "/var/log/prosody/prosody.err" };
    { levels = { min =  "info", max = "warn" }, to = "file", filename = "/var/log/prosody/prosody.log" };
}
```

But this gives me a warning about it being defined twice.

This said, I'd like to know why I would prefer `log = "*syslog"`, because there's probably a good reason it's set like this.
