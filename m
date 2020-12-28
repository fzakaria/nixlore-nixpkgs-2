From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 28 Dec 2020 09:00:55 +0000
Message-ID: <105815.c751639617@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-751639617
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`irb` doesn't work on macOS. It works on Linux.

```
for i in graalvm11-ce graalvm8-ce
do
  nix-build -I nixpkgs=. -o "${i}" -A pkgs."${i}"
done

graalvm11-ce/bin/graalpython -c 'print(1 + 1)' # OK
graalvm11-ce/bin/ruby -e 'puts(1 + 1)' # OK
graalvm11-ce/bin/node -e 'console.log(1 + 1)' # OK

echo '1 + 1' | graalvm11-ce/bin/graalpython # OK
echo '1 + 1' | graalvm11-ce/bin/irb # Could not find OpenSSL headers, install via Homebrew or MacPorts or set OPENSSL_PREFIX
echo '1 + 1' | graalvm11-ce/bin/node -i # OK
echo '1 + 1' | graalvm11-ce/bin/jshell # OK

graalvm8-ce/bin/graalpython -c 'print(1 + 1)' # OK
graalvm8-ce/bin/ruby -e 'puts(1 + 1)' # OK
graalvm8-ce/bin/node -e 'console.log(1 + 1)' # OK

echo '1 + 1' | graalvm8-ce/bin/graalpython # OK
echo '1 + 1' | graalvm8-ce/bin/irb # Could not find OpenSSL headers, install via Homebrew or MacPorts or set OPENSSL_PREFIX
echo '1 + 1' | graalvm8-ce/bin/node -i # OK
```
