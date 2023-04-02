From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nginx: update test script
Date: Sun, 02 Apr 2023 04:58:45 +0000
Message-ID: <211607.c1493224185@nixpkgs.nixlore.dev>
In-Reply-To: <211607@nixpkgs.nixlore.dev>
References: <211607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211607#issuecomment-1493224185
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is related or not:
> 
> ```
> webserver: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html
> webserver #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> webserver #                                  Dload  Upload   Total   Spent    Left  Speed
> webserver #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> (finished: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html, in 0.03 seconds)
> Test "check ETag if serving Nix store paths" failed with error: ""
> cleanup
> kill machine (pid 8)
> ```

The error is not related to this PR I don't know how to fix it.
Usually on the local server the test is successful, it is difficult to determine the cause. Increasing the timeout does not fix the error.
