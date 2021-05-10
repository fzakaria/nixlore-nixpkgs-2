From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Example for option services.tor.settings.HidServAuth
Date: Mon, 10 May 2021 08:54:01 +0000
Message-ID: <122429.c836410341@nixpkgs.nixlore.dev>
In-Reply-To: <122429@nixpkgs.nixlore.dev>
References: <122429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122429#issuecomment-836410341
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, is the problem that:
```
(settings: settings.onion + " " settings.auth)
```

should be:
```
(settings: settings.onion + " " + settings.auth)
```

In https://github.com/NixOS/nixpkgs/blob/63586475587d7e0e078291ad4b49b6f6a6885100/nixos/modules/services/security/tor.nix#L173 ?
