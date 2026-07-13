From: "MilitaoLucas" <MilitaoLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Mon, 13 Jul 2026 17:45:07 +0000
Message-ID: <159964.c4960899070@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-4960899070
X-GitHub-Login: MilitaoLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is still kind of a problem.., It is very inconsistent. this:
```nix
security.pam.loginLimits = [
    {
      domain = "*";
      type = "soft";
      item = "nofile";
      value = "8192";
    }
    {
      domain = "*";
      type = "hard";
      item = "nofile";
      value = "524288";
    }
  ];
```
worked for me for a while until it suddenly stopped working. 
Now, this works:
```nix
  security.pam.loginLimits = [
    {
      domain = "*";
      item = "nofile";
      type = "-";
      value = "32768";
    }
    {
      domain = "*";
      item = "memlock";
      type = "-";
      value = "32768";
    }
  ];
```

Sincerely, I don't know exactly what is happening, but the multiple ways to set this up don't feel like NixOS usually works...
