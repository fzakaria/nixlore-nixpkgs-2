From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Thu, 03 Mar 2022 13:24:56 +0000
Message-ID: <160782.c1058038468@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1058038468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, that's very strange. I'm not really sure what would cause this, `nixpkgs-review` should definitly be able to see/compile nonfree programs. When I ran it, it seems rustdesk was marked as broken which is also strange to me. Maybe @SuperSandro2000 knows why this could happen?

It fails to eval

```ShellSession
$ command nix-build -A rustdesk
error: Value must be a list!
(use '--show-trace' to show detailed location information)
```

ofborg treats unfree packages like they don't exist and they can contain evaluation errors, aliases, etc.
