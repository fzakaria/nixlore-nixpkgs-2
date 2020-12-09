From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journald: log nixos-version in entries
Date: Wed, 09 Dec 2020 19:03:34 +0000
Message-ID: <106081.c741983105@nixpkgs.nixlore.dev>
In-Reply-To: <106081@nixpkgs.nixlore.dev>
References: <106081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106081#issuecomment-741983105
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `switch-to-configuration.pl` already does include a

```
syslog(LOG_NOTICE, "switching to system configuration $out");
[…]
if ($res == 0) {
    syslog(LOG_NOTICE, "finished switching to system configuration $out");
} else {
    syslog(LOG_ERR, "switching to system configuration $out failed (status $res)");
}
```

There's also a line "booting system configuration …" logged at boot.

… making all this easily greppable.

I'm not sure if adding the system we currently switched to into every journal log entry, and patching it is worth the trouble. Any chance whatever log forwarder your using can attach this?
