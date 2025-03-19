From: "5donuts" <5donuts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User management: passwordFile does not work as advertised on current stable NixOS
Date: Wed, 19 Mar 2025 20:10:34 +0000
Message-ID: <148044.c2737984973@nixpkgs.nixlore.dev>
In-Reply-To: <148044@nixpkgs.nixlore.dev>
References: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044#issuecomment-2737984973
X-GitHub-Login: 5donuts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize this is a necrobump, but I've been trying to work through a similar problem and came across this issue.
When I create a password hash with `mkpasswd -m sha-512` and use that with `hashedPasswordFile`, I'm not able to login after provisioning a fresh system.

However, when I supply the exact same password hash to the `hashedPassword` option, then I _can_ login.
I suspect this is because my default text editor saves a trailing `\n` to text files.

So, despite `wc -l /path/to/my/hash.txt` indicating the file only has one line, that trailing newline must matter to the `hashedPasswordFile` option.

Folks running into this problem should double-check that the text file containing the password hash is indeed only one line, as noted by the [`hashedPasswordFile` description](https://search.nixos.org/options?channel=unstable&show=users.extraUsers.%3Cname%3E.hashedPasswordFile&from=0&size=50&sort=relevance&type=packages&query=hashedPasswordFile).
