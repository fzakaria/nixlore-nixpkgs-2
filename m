From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 19:31:59 +0000
Message-ID: <169115.c1101693940@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101693940
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like having an absolute path is fine, it should just be `/run/current-system/sw/bin/gh` instead of `/nix/store/ib0k4ghxrxrrb34wfxxwinp3rzp3z175-gh-2.7.0/bin/gh`. The issue is that the Go method `os.Executable` that is used on Linux returns the store path (/proc/self/exe dereferences symlinks). The method should instead be based on argv[0]:
- If it starts with a / assume it is a full path.
- If it contains a / assume it is a path relative to the current directory, and resolve to a full path
- If it contains no / search through the PATH environment variable for an executable with a matching name and use the path of that.

This logic is already implemented in os/exec.LookPath. So it's a one-line change from `if exe, err := os.Executable(); err == nil {` to `if exe, err := exec.LookPath(os.Args[0]); err == nil {`. I think the GH people would accept such a patch, maybe with a fallback to `os.Executable`.
