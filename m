From: "samuelludwig" <samuelludwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sun, 14 Nov 2021 15:11:51 +0000
Message-ID: <145528.c968308991@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#issuecomment-968308991
X-GitHub-Login: samuelludwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it seems the main functionality of this package is broken atm, in a similar way as to when I made my attempt.

`${copier} --help` correctly prints what's expected, however, beyond this help message, little works as it ought to:

If you set up a simple template like so:

```bash
mkdir my-template
cd my-template
echo "filename:
  type: str
  help: What's the name of the file?
  default: myDefaultName
  " > copier.yml
echo "Hi, I'm [[ filename ]]" > '[[ filename ]].txt.tmpl'
```

and then run `copier my-template cop-test`

you should get a prompt requesting a value for `filename`, supposing we entered "working", in `cop-test` there should then be one file named `working.txt` with the contents "`Hi, I'm working`".

When _this_ package is used, versus the copier installed via `pipx`, a similar (but not identical) prompt appears, and seems to accept a value, however you will find that only the raw file is copied over, with no substitutions done. So in `cop-test` there will be a file named `'[[ filename ]].txt.tmpl'` with the contents "`Hi, I'm [[ filename ]]`".
