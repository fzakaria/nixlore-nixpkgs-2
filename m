From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Thu, 14 Jul 2022 19:00:42 +0000
Message-ID: <170805.c1184793935@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1184793935
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@inexcode If you wish to run a pleroma instance you can run it using the NixOS service, which overloads the `cookieFile`, but you're correct in that the server fails to start too with RELEASE_COOKIE unset.

If you desperately need to run for testing purposes, you should be able to set RELEASE_COOKIE to a file in the command-line.

ex. 
```sh
$ dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /path/to/your/release/cookie
$ RELEASE_COOKIE=/path/to/your/release/cookie pleroma
```
