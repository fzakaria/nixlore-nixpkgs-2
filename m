From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.2 -> 14.2.1
Date: Thu, 26 Aug 2021 20:54:15 +0000
Message-ID: <135811.c906735558@nixpkgs.nixlore.dev>
In-Reply-To: <135811@nixpkgs.nixlore.dev>
References: <135811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135811#issuecomment-906735558
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Pages work in our setup. Not entirely sure how that differs from what the test does, but we do set these settings:
```
    services.gitlab.extraConfig.pages = {
        enabled = true;
        host = "some.host";
        port = 80;
        access_control = true;
    };
    services.gitlab.pagesExtraArgs = [ "-listen-proxy" "127.0.0.1:8090" "-config" "/var/lib/secrets/gitlab/pages.conf" "-log-verbose=true" "-artifacts-server=https://git.helsinki.tools/api/v4" ];
```
