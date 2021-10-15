From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gdm: Child process -1447 was already dead
Date: Fri, 15 Oct 2021 14:49:23 +0000
Message-ID: <141731.c944362736@nixpkgs.nixlore.dev>
In-Reply-To: <141731@nixpkgs.nixlore.dev>
References: <141731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141731#issuecomment-944362736
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that does not say anything useful. You can try

```nix
services = {
  xserver = {
    displayManager.gdm.debug = true;
    desktopManager.gnome.debug = true;
  };
};
```

and maybe also look at other units than display-manager.

Are you able to reproduce the issue again or was it a one time thing? Are there any core dumps?
