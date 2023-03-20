From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating Pharo to the latest version
Date: Mon, 20 Mar 2023 15:05:46 +0000
Message-ID: <97138.c1476402207@nixpkgs.nixlore.dev>
In-Reply-To: <97138@nixpkgs.nixlore.dev>
References: <97138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97138#issuecomment-1476402207
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi you need to set `security.pam.loginLimits` for the user you are running pharo as. For example:
```
  security.pam.loginLimits = [
    {
      domain = "qbit";
      type = "hard";
      item = "rtprio";
      value = "2";
    }
    {
      domain = "qbit";
      type = "soft";
      item = "rtprio";
      value = "2";
    }
  ];
```

That said, there are other issues like the version being to old to run recent images :D
