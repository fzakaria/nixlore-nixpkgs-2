From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install LaTeX with doc: too may open files
Date: Mon, 02 May 2022 10:34:07 +0000
Message-ID: <171218.c1114708931@nixpkgs.nixlore.dev>
In-Reply-To: <171218@nixpkgs.nixlore.dev>
References: <171218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171218#issuecomment-1114708931
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if I use
```
  security.pam.loginLimits = [{
    domain = "*";
    type = "soft";
    item = "nofile";
    value = "262144";
  }];
```
then it goes further (a smaller number may also work, but note that I need to switch to this parameters **before** installing texlive with documentation). It would be cool if large enough parameters were provided by default.
