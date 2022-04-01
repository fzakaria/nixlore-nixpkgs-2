From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Fri, 01 Apr 2022 03:04:38 +0000
Message-ID: <161570.c1085364823@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1085364823
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I added that as one of the options in the tool.  Here's some of the cases that it detects, correctly accounting for the list being split across multiple lines.

```
/Users/siraben/Git/forks/nixpkgs/pkgs/development/python-modules/paramiko/default.nix:32
[
  {
    text: 'checkInputs = [\n' +
      '    invoke\n' +
      '    mock\n' +
      '    pytest-relaxed\n' +
      '    pytestCheckHook\n' +
      '  ];',
    row: 31,
    column: 2
  }
]
/Users/siraben/Git/forks/nixpkgs/pkgs/development/python-modules/parfive/default.nix:38
[
  {
    text: 'checkInputs = [\n' +
      '    aiofiles\n' +
      '    pytest-asyncio\n' +
      '    pytest-localserver\n' +
      '    pytest-socket\n' +
      '    pytestCheckHook\n' +
      '  ];',
    row: 37,
    column: 2
  }
]
```
