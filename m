From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate-dominating-file: fix Darwin build
Date: Thu, 02 Feb 2023 02:12:08 +0000
Message-ID: <214069.r1280167779@nixpkgs.nixlore.dev>
In-Reply-To: <214069@nixpkgs.nixlore.dev>
References: <214069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214069#pullrequestreview-1280167779
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like this works as I'd expect on macOS:

Result of `nixpkgs-review pr 214069` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- locate-dominating-file
```console
$ env PATH= $(type -p locate-dominating-file)
Usage:
  locate-dominating-file file|dir [options]

  Outputs the closest parent directory containing the given file or directory
  name. If it doesn't find file that matches the name, the program exits with
  status code 1.

OPTIONS
  --print-dir  print directory name without file
  --no-print   do not print any message
  --help       prints this message

EXAMPLE

  $ cd /home/roman/my-project/src/internal/lib
  $ locate-dominating-file .env.sh
  => /home/roman/my-project/.env.sh

$ env PATH= $(type -p locate-dominating-file) .gitignore
/Users/abathur/.gitignore
```

Reviewed-by: abathur <abathur@users.noreply.github.com>
