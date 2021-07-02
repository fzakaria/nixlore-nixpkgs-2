From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.pkg: init at 5.3.0
Date: Fri, 02 Jul 2021 09:15:23 +0000
Message-ID: <128967.c872849659@nixpkgs.nixlore.dev>
In-Reply-To: <128967@nixpkgs.nixlore.dev>
References: <128967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128967#issuecomment-872849659
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently not working because something is broken in the node package instructions: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md

When running this:

> Run the script: (cd pkgs/development/node-packages && ./generate.sh).

We end up with:

```
http request GET https://registry.npmjs.org/@bitwarden%2Fcli
http 200 https://registry.npmjs.org/@bitwarden%2Fcli
fetching local directory: jslib/common from @bitwarden/cli
Error: ENOENT: no such file or directory, open '/home/cmcdragonkai/Projects/nixpkgs/pkgs/development/node-packages/@bitwarden/cli/jslib/common/package.json'
```

Then the `generate.sh` script breaks and we cannot proceed.
