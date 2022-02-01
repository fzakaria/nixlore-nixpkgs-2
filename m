From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.protobuf: disable broken pythonImportsCheck
Date: Tue, 01 Feb 2022 21:52:07 +0000
Message-ID: <157753.c1027321958@nixpkgs.nixlore.dev>
In-Reply-To: <157753@nixpkgs.nixlore.dev>
References: <157753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157753#issuecomment-1027321958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do something like:
```
postBuild = ''
  export PYTHONPATH=$out/${python.sitePackges}:$PYTHONPATH
'';
```
and that should work
