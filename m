From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: cleanup throws from before 2023-01-01
Date: Mon, 02 Oct 2023 05:43:21 +0000
Message-ID: <258462.c1742427110@nixpkgs.nixlore.dev>
In-Reply-To: <258462@nixpkgs.nixlore.dev>
References: <258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258462#issuecomment-1742427110
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On that revert it seems the issue came more from converting working aliases to throws, examples from 192681:

```
- ConfigArgParse = configargparse; # added 2021-03-18
+ ConfigArgParse = throw "'ConfigArgParse' has been renamed to/replaced by 'configargparse'"; # Converted to throw 2022-09-24
- dateutil = python-dateutil; # added 2021-07-03
+ dateutil = throw "'dateutil' has been renamed to/replaced by 'python-dateutil'"; # Converted to throw 2022-09-24
- diff_cover = diff-cover; # added 2021-07-02
+ diff_cover = throw "'diff_cover' has been renamed to/replaced by 'diff-cover'"; # Converted to throw 2022-09-24
```

and 192870 drops a throw less than a month after creation. In this case these throws have been in aliases for at least 10 months.
