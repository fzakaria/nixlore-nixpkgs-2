From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: correcting #224242
Date: Sun, 02 Apr 2023 10:04:02 +0000
Message-ID: <224279.r1368054939@nixpkgs.nixlore.dev>
In-Reply-To: <224279@nixpkgs.nixlore.dev>
References: <224279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224279#pullrequestreview-1368054939
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not work under NixOS, where there is no `/bin/bash`. (#188221)

```bash
$ nextflow run nextflow-io/hello
N E X T F L O W  ~  version 22.10.6
Launching `https://github.com/nextflow-io/hello` [disturbed_meucci] DSL2 - revision: 1d71f857bb [master]
executor >  local (3)
executor >  local (3)
[4f/09c011] process > sayHello (3) [100%] 3 of 3, failed: 3
Error executing process > 'sayHello (2)'

Caused by:
  Cannot run program "/bin/bash": error=2, No such file or directory

Command executed:

  echo 'Ciao world!'

Command exit status:
  -

Command output:
  (empty)

Tip: you can replicate the issue by changing to the process work dir and entering the command `bash .command.run`
```
