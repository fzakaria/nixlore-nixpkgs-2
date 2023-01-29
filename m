From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 17:32:10 +0000
Message-ID: <213320.c1407723701@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#issuecomment-1407723701
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(... and now I'm looking at turning this on in my config I saw the services.prosody.package example overrides libs to add something, so all one had to do would be

```
  services.prosoddy = {
    package = pkgs.prosody.override {
      withExtraLibs = [ pkgs.luaPackages.luaossl ];
    };
    extraModules = [
      "cloud_notify_encrypted"
      "cloud_notify_priority_tag"
      "cloud_notify_filter"
    ];
  };
```

so this is really only an advantage for documentation, I guess? I hadn't seen lua extra libs was that easy, and it took me a while to discover Siskin needed these modules in the first place...)
