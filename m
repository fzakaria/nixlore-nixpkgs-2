From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finally handle wrappers correctly to make them invisible to applications
Date: Thu, 16 Dec 2021 10:48:38 +0000
Message-ID: <150841.c995658974@nixpkgs.nixlore.dev>
In-Reply-To: <150841@nixpkgs.nixlore.dev>
References: <150841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150841#issuecomment-995658974
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment, but I'm not sure to get your point.

The manpage only says that `$0` should point to a bash script right? Which is what my solution proposes (note that this is not the case of https://github.com/NixOS/nixpkgs/pull/124556 in that case the bash script is in fact an executable and will not run at all when typing `bash myscript`). Admittedly, running `bash myscript` with my proposed solution will not provide the appropriate variable environment (except by patching bash, by sourcing the target script  as you mentioned, or simply to add the patching code at the beginning of the script), only `./myscript` will do. However, I argue that in practice this is not too much of a problem: indeed, when we first start a program (say by clicking on its desktop icon), we typically run the executable. Now, if internally the program calls `bash myscript`, then the environment variable are already properly configured since it was already called with the appropriate environment before and environment variable propagates nicely. Actually, the proposed solution has some other advantages: it is for instance possible now to write `python myscript.py` (with the same consequences as the one we have for bash of course) while before this command would have failed.

Of course, the more robust solution would certainly to add the environment variable directly at the beginning of the script. But it means that we need to know for each scripting language a way to populate properly and robustly the environment variable, which may be hard to do reliably. But if I'm not wrong it's how the python wrapper already works right? After, another solution is imaginable: we can apply the robust solution which edit each script when the language is known, and if not fallback to a generic, language agnostic solution.

For `/usr/bin/env`, I've a few remarks:
- first, when packaging, nix anyway tries to get rid of `/usr/bin/env` as it adds unpurity. This is what I did in my above solution using `patchShebangs`.
- secondly, I'm not sure what you mean when you say that `/usr/bin/env` does not pass an `argv[0]`, but for sure scripts calling `/usr/bin/env` can use `$0`. The above script is an example, and here is another:
```
$ cat test.py
#!/usr/bin/env python3

import sys
print("Here is my name {}".format(sys.argv[0]))

$ ./test.py 
Here is my name ./test.py
```

If I did not get your point, maybe you could propose a precise scenario in which my proposed solution fails when packaging a program, and is a regression compared to the current system?
