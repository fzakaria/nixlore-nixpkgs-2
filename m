From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Tue, 31 Aug 2021 17:53:15 +0000
Message-ID: <135810.c909458491@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-909458491
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are barking up the wrong tree here. After a good nights sleep I realized that it's just gtk3 that's failing. So all we need to do is remove the GTK dependency from the bootstrap JDK, and use a headless jre, and all seems well.

```nix
  jre8_trueHeadless = (pkgs.openjdk8.override
    { openjdk8-bootstrap = pkgs.openjdk8-bootstrap.override { gtkSupport = false; };
      headless = true;
      enableGnome2 = false;
    }).jre;
```

Seems to do the job. @edwtjo is it sensible to disable gtkSupport on the bootstrap JDK? I don't fully understand what the bootstrap JDK needs to be able to do. Is this just needed for building OpenJDK?
