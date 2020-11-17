From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarchism: fix src
Date: Tue, 17 Nov 2020 17:03:33 +0000
Message-ID: <104059.c729065724@nixpkgs.nixlore.dev>
In-Reply-To: <104059@nixpkgs.nixlore.dev>
References: <104059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104059#issuecomment-729065724
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I'm not sure when the quoting change happened, but it definitely broke the existing derivation:

```
# original derivation
[raghav@ch-misc:~/nixpkgs/nixpkgs]$ nix-build -A anarchism.src --check
these paths will be fetched (4.96 MiB download, 23.03 MiB unpacked):
  /nix/store/b2ysy661mghxln49a9w4xa9dmsavc8xl-source
copying path '/nix/store/b2ysy661mghxln49a9w4xa9dmsavc8xl-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/fmmgnpdma2lh07hqak36hzkxp5hi5qvl-source.drv'...

trying https://salsa.debian.org/api/v4/projects/debian%2Fanarchism/repository/archive.tar.gz?sha=debian%252F15.3-1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
builder for '/nix/store/fmmgnpdma2lh07hqak36hzkxp5hi5qvl-source.drv' failed with exit code 1
error: build of '/nix/store/fmmgnpdma2lh07hqak36hzkxp5hi5qvl-source.drv' failed

# after fix
[raghav@ch-misc:~/nixpkgs/nixpkgs]$ nix-build -A anarchism.src --check
checking outputs of '/nix/store/dvkr5q231l30dr2s08rbi89wc0nqy6y5-source.drv'...

trying https://salsa.debian.org/api/v4/projects/debian%2Fanarchism/repository/archive.tar.gz?sha=debian%2F15.3-1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 7974k    0 7974k    0     0  2816k      0 --:--:--  0:00:02 --:--:-- 2817k
unpacking source archive /build/archive.tar.gz?sha=debian%2F15.3-1
/nix/store/b2ysy661mghxln49a9w4xa9dmsavc8xl-source
```

I'm currently trying to check the `src` for the entire tree, so might find other similar cases - will make PRs as I find them
