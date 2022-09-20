From: "Vivien-lelouette" <Vivien-lelouette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Tue, 20 Sep 2022 17:30:31 +0000
Message-ID: <159964.c1252682060@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-1252682060
X-GitHub-Login: Vivien-lelouette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue. Turns out you need to set the limit for a systemd service linked to your user.

You do that using the following snippet:

```
 systemd.services."user@1000".serviceConfig.LimitNOFILE = "32768";
  security.pam.loginLimits = [
    { domain = "*"; item = "nofile"; type = "-"; value = "32768"; }
    { domain = "*"; item = "memlock"; type = "-"; value = "32768"; }
  ];
```

This worked for me. It is worth noting I am using flakes.
