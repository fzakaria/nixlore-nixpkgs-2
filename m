From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wordpress: 5.6.2 -> 5.6.4
Date: Wed, 26 May 2021 18:39:25 +0000
Message-ID: <124517.c849026951@nixpkgs.nixlore.dev>
In-Reply-To: <124517@nixpkgs.nixlore.dev>
References: <124517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124517#issuecomment-849026951
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I think this is https://superuser.com/questions/554855/how-can-i-fix-a-broken-pipe-error so it should be "normal"

The underlying commands are like
```bash
  echo "define('AUTH_KEY', '`tr -dc a-zA-Z0-9 </dev/urandom | head -c 64`');" >> "/var/lib/wordpress/blog.pi.example.org/secret-keys.php"
```
Alternative would probably be something like:
```bash
head -c 32 /dev/urandom | base64 --wrap=0
```
