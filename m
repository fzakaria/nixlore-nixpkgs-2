From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git not found when trying to upgrade pubs
Date: Mon, 10 Aug 2020 22:23:56 +0000
Message-ID: <94663.c671619798@nixpkgs.nixlore.dev>
In-Reply-To: <94663@nixpkgs.nixlore.dev>
References: <94663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94663#issuecomment-671619798
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You _can_ add git to `checkInputs` with a line like this in your overrideAttrs:
```
    checkInputs = old.checkInputs ++ [ git ];
```
(Depending on the context, you might need `pkgs.git` or `self.git` or something else, depending what's in scope)
However, that doesn't actually get you much further:
```
======================================================================
ERROR: test_git (tests.test_git.TestGitPlugin)
-------------------------full---------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_git.py", line 26, in test_git
    hash_a = git_hash(self.default_pubs_dir)
  File "/build/source/tests/test_git.py", line 12, in git_hash
    return subprocess.check_output(hash_cmd)
  File "/nix/store/1l23hylw0nxrfdd12cyp9lsasgdm5fwd-python3-3.7.7/lib/python3.7/subprocess.py", line 411, in check_output
    **kwargs).stdout
  File "/nix/store/1l23hylw0nxrfdd12cyp9lsasgdm5fwd-python3-3.7.7/lib/python3.7/subprocess.py", line 512, in run
    output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '('git', '-C', '/build/tmp4167cgcg/pubs', 'rev-parse', 'HEAD')' returned non-zero exit status 128.

======================================================================
ERROR: test_manual (tests.test_git.TestGitPlugin)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/pubs/pubs_cmd.py", line 104, in execute
    args.func(conf, args)
  File "/build/source/pubs/plugs/git/git.py", line 64, in command
    self.shell(' '.join([shell_quote(a) for a in args.arguments]), command=True)
  File "/build/source/pubs/plugs/git/git.py", line 85, in shell
    'https://github.com/pubs/pubs/issues')
RuntimeError: The git plugin encountered an error when running the git command:
git -C /build/tmp5e8h1b_u/pubs -c color.ui=always commit -m '"initial_commit"'

Returned output:

*** Please tell me who you are.

Run

  git config --global user.email "you@example.com"
  git config --global user.name "Your Name"

to set your account's default identity.
Omit --global to set the identity only in this repository.

fatal: unable to auto-detect email address (got 'nixbld@localhost.(none)')

If needed, you may fix the state of the /build/tmp5e8h1b_u/pubs git repository manually.
If relevant, you may submit a bug report at https://github.com/pubs/pubs/issues
```
Looks like the second failure, `test_manual` is because the test expects git to be pre-configured with the committer's details, which in a nix build sandbox it isn't. I believe they could probably fix this test by setting some environment variables. e.g. I believe something like this won't try to read the git config because all the info it needs is already in the environment:
```
GIT_AUTHOR_NAME="AuthorName" GIT_AUTHOR_EMAIL="author@test.email" GIT_COMMITTER_NAME="CommitterName" GIT_COMMITTER_EMAIL="committer@test.email" git -C /build/tmp5e8h1b_u/pubs -c color.ui=always commit -m '"initial_commit"'
```
As for the first failure, `test_git`... I'm not sure if it's trying to use the sources as a git repo in the test (and failing because `fetchFromGitHub` just downloads an archive tarball, without the `.git` directory, not an actual git repo), or whether it's just getting its paths muddled in some way.

If you just want to get it built and aren't too worried about the git tests, you can simply remove the offending test file by adding something like this to your overrideAttrs:
```
    preCheck = ''rm tests/test_git.py'';
```
This will delete the `test_git.py` before running the check phase. `setup.py` uses a `test_*.py`glob to find test files, so it doesn't even know it ever existed. This resulted in a successful build for me.
