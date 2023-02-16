From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Thu, 16 Feb 2023 22:41:09 +0000
Message-ID: <129425.c1433826203@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1433826203
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there should be an option to allow home-assistant's pip resolver to work -- on the podman install at least, it installs in HASS' data directory, so while stateful, it should work on NixOS.

That's as easy as
```
services.home-assistant.package = pkgs.home-assistant.override {
  skipPip = false;
}
```
