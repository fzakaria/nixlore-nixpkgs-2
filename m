From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 17:41:27 +0000
Message-ID: <152756.c1003123115@nixpkgs.nixlore.dev>
In-Reply-To: <152756@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#issuecomment-1003123115
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some simple way to test it?
> 
> CC @lucasew.

- cd to the nixpkgs root
- `NIX_PATH=nixpkgs=$(pwd)`
- `nix-shell -p python3 python3Packages.pysimplegui`
- `python`
- Then use a code sample on the repl, or call a script
For example:
```python
import PySimpleGUI as sg

layout = [[sg.Button(f'{row}, {col}') for col in range(4)] for row in range(4)]

event, values = sg.Window('List Comprehensions', layout).read(close=True)
```
