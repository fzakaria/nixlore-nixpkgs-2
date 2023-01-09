From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: optimize exitHook
Date: Mon, 09 Jan 2023 20:24:44 +0000
Message-ID: <209506.c1376272123@nixpkgs.nixlore.dev>
In-Reply-To: <209506@nixpkgs.nixlore.dev>
References: <209506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209506#issuecomment-1376272123
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, apparently it's a syntax error having an empty then clause:
```
client # [   13.485210] dhcpcd[614]: /etc/dhcpcd.exit-hook: line 10: syntax error near unexpected token `fi'
client # [   13.498172] dhcpcd[614]: /etc/dhcpcd.exit-hook: line 10: `fi'
```
The easy way out is to put a noop `:` before the `optionalString`s.
