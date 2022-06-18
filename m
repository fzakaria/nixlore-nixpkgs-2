From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 17:53:02 +0000
Message-ID: <178163.c1159523937@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159523937
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backtrace points to [pk-backend-nix.cc#L703](https://github.com/PackageKit/PackageKit/blob/30bb82da8d4161330a6d7a20c9989149303421a1/backends/nix/pk-backend-nix.cc#L703):
```
		auto attrOrSuggestions = nix_get_attr_or_suggestions (*priv->state, priv->defaultFlake, "legacyPackages." + nix::settings.thisSystem.get () + "." + i.attrPath);
		auto cursor = *attrOrSuggestions;      <-- crashes here
```
