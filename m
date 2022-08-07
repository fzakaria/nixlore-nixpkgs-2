From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "docker-compose build" fails due to networking issue, "docker build" is fine
Date: Sun, 07 Aug 2022 11:38:12 +0000
Message-ID: <185418.c1207388736@nixpkgs.nixlore.dev>
In-Reply-To: <185418@nixpkgs.nixlore.dev>
References: <185418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185418#issuecomment-1207388736
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Patryk27 when using BuildKit with `docker build`, it causes the command to fail (in much the same way as `docker-compose` does):


```
❯ DOCKER_BUILDKIT=1 docker build --no-cache -f Dockerfile_fork_rjarry -t aaronkelly/aerc .
[+] Building 12.7s (8/12)
 => [internal] load build definition from Dockerfile_fork_rjarry                                                                   0.4s
 => => transferring dockerfile: 1.08kB                                                                                             0.0s
 => [internal] load .dockerignore                                                                                                  0.4s
 => => transferring context: 2B                                                                                                    0.0s
 => [internal] load metadata for docker.io/library/alpine:edge                                                                     0.0s
 => [internal] load build context                                                                                                  0.3s
 => => transferring context: 97.03kB                                                                                               0.0s
 => CACHED [builder 1/4] FROM docker.io/library/alpine:edge                                                                        0.0s
 => [builder 2/4] COPY . /app                                                                                                      0.5s
 => [builder 3/4] WORKDIR app                                                                                                      0.3s
 => ERROR [builder 4/4] RUN apk update &&         apk add --no-cache             alpine-sdk             git             go        10.7s
------
 > [builder 4/4] RUN apk update &&         apk add --no-cache             alpine-sdk             git             go             scdoc 	   w3m 	    dante &&         git clone "https://git.sr.ht/~rjarry/aerc" &&         cd aerc &&         make &&         make install:
#8 0.444 fetch https://dl-cdn.alpinelinux.org/alpine/edge/main/x86_64/APKINDEX.tar.gz
#8 5.450 ERROR: https://dl-cdn.alpinelinux.org/alpine/edge/main: temporary error (try again later)
#8 5.450 WARNING: Ignoring https://dl-cdn.alpinelinux.org/alpine/edge/main: No such file or directory
#8 5.450 fetch https://dl-cdn.alpinelinux.org/alpine/edge/community/x86_64/APKINDEX.tar.gz
#8 10.46 ERROR: https://dl-cdn.alpinelinux.org/alpine/edge/community: temporary error (try again later)
#8 10.46 WARNING: Ignoring https://dl-cdn.alpinelinux.org/alpine/edge/community: No such file or directory
#8 10.46 2 errors; 14 distinct packages available
------
executor failed running [/bin/sh -c apk update &&         apk add --no-cache             alpine-sdk             git             go             scdoc 	    w3m 	    dante &&         git clone "$GIT_REPO" &&         cd aerc &&         make &&         make install]: exit code: 2
```
