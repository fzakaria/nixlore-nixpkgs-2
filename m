From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlfluff: 1.4.2 -> 1.4.5
Date: Tue, 20 Dec 2022 17:56:38 +0000
Message-ID: <207014.r1224920444@nixpkgs.nixlore.dev>
In-Reply-To: <207014@nixpkgs.nixlore.dev>
References: <207014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207014#pullrequestreview-1224920444
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested output, seems to work.

```
[nix-shell:~/.cache/nixpkgs-review/pr-207014-2]$ echo "  SELECT a  +  b FROM tbl;  " | sqlfluff lint - --dialect ansi
== [stdin] FAIL                                                                                                                                                                                                                               
L:   1 | P:   1 | L039 | Expected only single space before 'SELECT' keyword.
                       | Found '  '.
L:   1 | P:   1 | L050 | Files must not begin with newlines or whitespace.
L:   1 | P:   3 | L003 | First line has unexpected indent
L:   1 | P:  11 | L039 | Expected only single space before binary operator '+'.
                       | Found '  '.
L:   1 | P:  14 | L039 | Expected only single space before naked identifier.
                       | Found '  '.
L:   1 | P:  27 | L001 | Unnecessary trailing whitespace.
All Finished 📜 🎉!

[nix-shell:~/.cache/nixpkgs-review/pr-207014-2]$ sqlfluff version
1.4.5
```

Reviewed-by: clerie <clerie@users.noreply.github.com>
