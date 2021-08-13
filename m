From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre does not find jeepney Python module
Date: Fri, 13 Aug 2021 20:28:25 +0000
Message-ID: <133595.c898704016@nixpkgs.nixlore.dev>
In-Reply-To: <133595@nixpkgs.nixlore.dev>
References: <133595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133595#issuecomment-898704016
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've submitted a PR for this, but if you need a temporary fix replace `calibre` in your `systemPackages` with:

```
(calibre.overrideAttrs (o: { nativeBuildInputs = o.nativeBuildInputs ++ [ python3Packages.jeepney ];}))
```

or if you also wish to get the DeDRM plugin working too:

```
(calibre.overrideAttrs (o: { nativeBuildInputs = o.nativeBuildInputs ++ [ python3Packages.pycryptodome python3Packages.jeepney ];}))
```
