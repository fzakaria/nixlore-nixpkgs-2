From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hatch check phase fail at build time
Date: Fri, 20 Jan 2023 21:14:38 +0000
Message-ID: <209358.c1398950355@nixpkgs.nixlore.dev>
In-Reply-To: <209358@nixpkgs.nixlore.dev>
References: <209358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209358#issuecomment-1398950355
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hatch test specifies that it should [call `python` without any version number](https://github.com/pypa/hatch/blob/hatch-v1.6.3/tests/cli/run/test_run.py#L499) after, 
but the test is already being run with `python3.10`.  Therefore the `sys.executable` will return a different filenames 
and thus fail. 

It is common that python installations has python installed with a real file `python3.10` and a link named`python` to that file.  

So perhaps the [test on line 518](https://github.com/pypa/hatch/blob/hatch-v1.6.3/tests/cli/run/test_run.py#L518) should use [`os.path.realpath(...)`](https://docs.python.org/3.10/library/os.path.html#os.path.realpath) to follow the `sys.executable` to get the real filenames of the interpreters when checking that the newly created environment uses the same python interpreter as the program running the tests.
