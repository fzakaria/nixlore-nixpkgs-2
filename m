From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Wed, 11 Mar 2026 20:42:35 +0000
Message-ID: <197598.c4042086195@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-4042086195
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is also worth noting that KDE has a standardized config system that uses INI with cursed nested sections:

```ini
[Plugins][Favorites]
plugins=krunner_sessions
```

It would be nice if there was an easy way to support this as well. But the curse of INI is that it is more of a style than a defined format.

A simple hack to workaround is just disabling section name escaping:

```nix
kde-ini = lib.generators.toINI {
	mkSectionName = lib.id;
} {
	"Plugins][Favorites" = {
		plugins = "krunner_sessions";
	};
};
```
